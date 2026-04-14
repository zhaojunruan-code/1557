import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { ChevronLeft, X } from 'lucide-react';

export default function Gallery({ title = "图片展示" }: { title?: string }) {
  const navigate = useNavigate();
  const [previewImage, setPreviewImage] = useState<string | null>(null);

  // Generate some placeholder images for the gallery
  const images = Array.from({ length: 12 }).map((_, i) => `https://picsum.photos/seed/${title}${i}/600/600`);

  return (
    <div className="min-h-screen bg-gray-50">
      {/* Header */}
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex items-center border-b border-gray-100">
        <ChevronLeft className="cursor-pointer" onClick={() => navigate(-1)} />
        <h1 className="flex-1 text-center text-lg font-medium mr-6">{title}</h1>
      </div>

      {/* Image Grid */}
      <div className="p-4 grid grid-cols-2 gap-3">
        {images.map((src, idx) => (
          <div 
            key={idx} 
            className="aspect-square rounded-lg overflow-hidden bg-gray-200 cursor-pointer shadow-sm active:scale-95 transition-transform"
            onClick={() => setPreviewImage(src)}
          >
            <img src={src} alt={`Gallery ${idx}`} className="w-full h-full object-cover" />
          </div>
        ))}
      </div>

      {/* Fullscreen Image Preview Modal */}
      {previewImage && (
        <div 
          className="fixed inset-0 z-50 bg-black bg-opacity-95 flex items-center justify-center p-4"
          onClick={() => setPreviewImage(null)}
        >
          <X 
            className="absolute top-6 right-6 text-white cursor-pointer opacity-80 hover:opacity-100" 
            size={32} 
            onClick={(e) => {
              e.stopPropagation();
              setPreviewImage(null);
            }}
          />
          <img 
            src={previewImage} 
            alt="Preview" 
            className="max-w-full max-h-full object-contain rounded"
            onClick={(e) => e.stopPropagation()} // Prevent closing when clicking the image itself
          />
        </div>
      )}
    </div>
  );
}
