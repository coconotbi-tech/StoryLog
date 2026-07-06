import '../models/sticker.dart';
import '../models/sticker_category.dart';

/// picsum.photos 시드 URL로 카테고리별 더미 스티커 16개
const List<Sticker> dummyStickers = [
  // 감성문구 (5개)
  Sticker(
    id: 'mood-01',
    name: '오늘도 화이팅',
    imageUrl: 'https://picsum.photos/seed/storylog-mood-01/240/240',
    category: StickerCategory.moodText,
  ),
  Sticker(
    id: 'mood-02',
    name: '좋은 하루',
    imageUrl: 'https://picsum.photos/seed/storylog-mood-02/240/240',
    category: StickerCategory.moodText,
  ),
  Sticker(
    id: 'mood-03',
    name: '행복 가득',
    imageUrl: 'https://picsum.photos/seed/storylog-mood-03/240/240',
    category: StickerCategory.moodText,
  ),
  Sticker(
    id: 'mood-04',
    name: '사랑해요',
    imageUrl: 'https://picsum.photos/seed/storylog-mood-04/240/240',
    category: StickerCategory.moodText,
  ),
  Sticker(
    id: 'mood-05',
    name: '꿈꾸는 밤',
    imageUrl: 'https://picsum.photos/seed/storylog-mood-05/240/240',
    category: StickerCategory.moodText,
  ),

  // Y2K (5개)
  Sticker(
    id: 'y2k-01',
    name: '네온 하트',
    imageUrl: 'https://picsum.photos/seed/storylog-y2k-01/240/240',
    category: StickerCategory.y2k,
  ),
  Sticker(
    id: 'y2k-02',
    name: '글리터 스타',
    imageUrl: 'https://picsum.photos/seed/storylog-y2k-02/240/240',
    category: StickerCategory.y2k,
  ),
  Sticker(
    id: 'y2k-03',
    name: '레트로 카메라',
    imageUrl: 'https://picsum.photos/seed/storylog-y2k-03/240/240',
    category: StickerCategory.y2k,
  ),
  Sticker(
    id: 'y2k-04',
    name: 'CD 디스크',
    imageUrl: 'https://picsum.photos/seed/storylog-y2k-04/240/240',
    category: StickerCategory.y2k,
  ),
  Sticker(
    id: 'y2k-05',
    name: '핑크 버블',
    imageUrl: 'https://picsum.photos/seed/storylog-y2k-05/240/240',
    category: StickerCategory.y2k,
  ),

  // 손그림 (6개)
  Sticker(
    id: 'draw-01',
    name: '웃는 얼굴',
    imageUrl: 'https://picsum.photos/seed/storylog-draw-01/240/240',
    category: StickerCategory.handDrawn,
  ),
  Sticker(
    id: 'draw-02',
    name: '하트 낙서',
    imageUrl: 'https://picsum.photos/seed/storylog-draw-02/240/240',
    category: StickerCategory.handDrawn,
  ),
  Sticker(
    id: 'draw-03',
    name: '별 스케치',
    imageUrl: 'https://picsum.photos/seed/storylog-draw-03/240/240',
    category: StickerCategory.handDrawn,
  ),
  Sticker(
    id: 'draw-04',
    name: '구름 그림',
    imageUrl: 'https://picsum.photos/seed/storylog-draw-04/240/240',
    category: StickerCategory.handDrawn,
  ),
  Sticker(
    id: 'draw-05',
    name: '꽃 낙서',
    imageUrl: 'https://picsum.photos/seed/storylog-draw-05/240/240',
    category: StickerCategory.handDrawn,
  ),
  Sticker(
    id: 'draw-06',
    name: '고양이 러프',
    imageUrl: 'https://picsum.photos/seed/storylog-draw-06/240/240',
    category: StickerCategory.handDrawn,
  ),
];
