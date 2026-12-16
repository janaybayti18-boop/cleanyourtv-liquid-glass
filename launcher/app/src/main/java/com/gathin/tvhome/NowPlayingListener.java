package com.gathin.tvhome;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.service.notification.NotificationListenerService;

import java.util.List;

/**
 * Reads active media sessions (such as LastWave) for the Home "Now Playing" glass card.
 * Requires notification-listener access (granted via `cmd notification allow_listener`).
 */
public final class NowPlayingListener extends NotificationListenerService {

    static final class Track {
        final String title;
        final String artist;
        final String pkg;
        final Bitmap art;
        final boolean playing;

        Track(String title, String artist, String pkg, Bitmap art, boolean playing) {
            this.title = title;
            this.artist = artist;
            this.pkg = pkg;
            this.art = art;
            this.playing = playing;
        }
    }

    static Track query(Context ctx) {
        try {
            MediaSessionManager mgr = (MediaSessionManager) ctx.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if (mgr == null) return null;
            ComponentName cn = new ComponentName(ctx, NowPlayingListener.class);
            List<MediaController> controllers = mgr.getActiveSessions(cn);
            if (controllers == null || controllers.isEmpty()) return null;
            MediaController best = null;
            for (MediaController mc : controllers) {
                PlaybackState st = mc.getPlaybackState();
                if (st == null) continue;
                int state = st.getState();
                if (state == PlaybackState.STATE_PLAYING || state == PlaybackState.STATE_BUFFERING) {
                    best = mc;
                    if ("com.lastwave.app".equals(mc.getPackageName())) break;
                } else if (best == null && state == PlaybackState.STATE_PAUSED) {
                    best = mc;
                }
            }
            if (best == null) return null;
            MediaMetadata meta = best.getMetadata();
            if (meta == null) return null;
            String title = meta.getString(MediaMetadata.METADATA_KEY_TITLE);
            if (title == null || title.trim().isEmpty()) return null;
            String artist = meta.getString(MediaMetadata.METADATA_KEY_ARTIST);
            if (artist == null || artist.trim().isEmpty()) {
                artist = meta.getString(MediaMetadata.METADATA_KEY_ALBUM_ARTIST);
            }
            Bitmap art = meta.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
            if (art == null) art = meta.getBitmap(MediaMetadata.METADATA_KEY_ART);
            PlaybackState st = best.getPlaybackState();
            boolean playing = st != null && st.getState() == PlaybackState.STATE_PLAYING;
            return new Track(title.trim(), artist == null ? "" : artist.trim(), best.getPackageName(), art, playing);
        } catch (RuntimeException ignored) {
            return null;
        }
    }
}
