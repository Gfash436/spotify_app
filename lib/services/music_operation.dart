import 'package:spotify_app/models/music_model.dart';

class MusicOperation {
  MusicOperation._();

  static List<MusicModel> getMusics() {
    return <MusicModel>[
      MusicModel(
        name: 'Afrobeat',
        image:
            'https://pbs.twimg.com/profile_images/671535319007690752/KuQxAARR_400x400.png',
        desc: 'Song of the Africans',
        audioUrl: '',
      ),
      MusicModel(
        name: 'Gospel',
        image:
            'https://pbs.twimg.com/profile_images/671535319007690752/KuQxAARR_400x400.png',
        desc: 'All sort of gosple songs',
        audioUrl: '',
      ),
      MusicModel(
        name: 'Traditional',
        image:
            'https://pbs.twimg.com/profile_images/671535319007690752/KuQxAARR_400x400.png',
        desc: 'African traditional songs',
        audioUrl: '',
      ),
    ];
  }
}
