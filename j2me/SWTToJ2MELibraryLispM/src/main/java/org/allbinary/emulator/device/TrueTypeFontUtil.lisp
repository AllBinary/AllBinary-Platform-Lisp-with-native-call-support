;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.emulator.device

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;TTF
(defclass TrueTypeFontUtil (TrueTypeFontUtilBase)
  ((f_preResourceImageUtil :initform nil)
   (f_widthFloatArray :initform nil)
   (f_fontImage :initform nil)
   (f_widthScale :initform 0.0f0)))

(defvar TrueTypeFontUtil.jcell_instance :jnone)
(defun TrueTypeFontUtil.jstatic_instance ()
  (when (eq TrueTypeFontUtil.jcell_instance :jnone) (setf TrueTypeFontUtil.jcell_instance (TrueTypeFontUtil.jnew_0)))
  TrueTypeFontUtil.jcell_instance)
(defun (setf TrueTypeFontUtil.jstatic_instance) (value) (setf TrueTypeFontUtil.jcell_instance value))

    
(defun TrueTypeFontUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TrueTypeFontUtil.jstatic_instance)))))

    
(defun TrueTypeFontUtil.jnew_0 ()
  (let ((this (make-instance 'TrueTypeFontUtil)))
    (TrueTypeFontUtil.jinit_0 this)
    this))

(defun TrueTypeFontUtil.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "TrueTypeFontUtilBase" 1 this 2)
    (setf (slot-value this 'f_preResourceImageUtil) (PreResourceImageUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_fontImage) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
     nil)
        (if (AvianUtil.jm_isAvian_0)
            (progn
            (setf (slot-value this 'f_widthFloatArray) (vector 1504.0f0 967.0f0 527.0f0 961.0f0 957.0f0 1087.0f0 920.0f0 954.0f0 973.0f0 961.0f0 955.0f0 1296.0f0 1013.0f0 1106.0f0 1167.0f0 815.0f0 815.0f0 1216.0f0 1110.0f0 170.0f0 520.0f0 1056.0f0 815.0f0 1448.0f0 1142.0f0 1345.0f0 927.0f0 1345.0f0 1030.0f0 920.0f0 1096.0f0 1119.0f0 1219.0f0 1841.0f0 1166.0f0 1147.0f0 1005.0f0 879.0f0 965.0f0 792.0f0 964.0f0 927.0f0 753.0f0 1034.0f0 916.0f0 196.0f0 469.0f0 877.0f0 166.0f0 1563.0f0 916.0f0 1007.0f0 965.0f0 964.0f0 631.0f0 777.0f0 649.0f0 917.0f0 1026.0f0 1548.0f0 993.0f0 1028.0f0 795.0f0 241.0f0 798.0f0 241.0f0 905.0f0 1477.0f0 393.0f0 961.0f0 961.0f0 961.0f0 961.0f0 555.0f0 1029.0f0 1010.0f0 1378.0f0 952.0f0 952.0f0 952.0f0 952.0f0 463.0f0 463.0f0 926.0f0 961.0f0 491.0f0 930.0f0 457.0f0 457.0f0 644.0f0 643.0f0 326.0f0 186.0f0 1219.0f0 241.0f0 1599.0f0 961.0f0 302.0f0 711.0f0 961.0f0 961.0f0 710.0f0 141.0f0 1504.0f0 1504.0f0 1504.0f0 1504.0f0 1504.0f0 1504.0f0 1504.0f0 1504.0f0)))
            (progn
            (setf (slot-value this 'f_widthFloatArray) (vector 1504.0f0 967.0f0 527.0f0 961.0f0 957.0f0 1087.0f0 920.0f0 954.0f0 973.0f0 961.0f0 955.0f0 1296.0f0 1013.0f0 1106.0f0 1167.0f0 815.0f0 815.0f0 1216.0f0 1110.0f0 170.0f0 520.0f0 1056.0f0 815.0f0 1448.0f0 1142.0f0 1345.0f0 927.0f0 1345.0f0 1030.0f0 920.0f0 1096.0f0 1119.0f0 1219.0f0 1841.0f0 1166.0f0 1147.0f0 1005.0f0 879.0f0 965.0f0 792.0f0 964.0f0 927.0f0 753.0f0 1034.0f0 916.0f0 196.0f0 469.0f0 877.0f0 166.0f0 1563.0f0 916.0f0 1007.0f0 965.0f0 964.0f0 631.0f0 777.0f0 649.0f0 917.0f0 1026.0f0 1548.0f0 993.0f0 1028.0f0 795.0f0 241.0f0 798.0f0 241.0f0 905.0f0 1477.0f0 393.0f0 961.0f0 555.0f0 1029.0f0 1010.0f0 1378.0f0 952.0f0 463.0f0 463.0f0 926.0f0 961.0f0 491.0f0 930.0f0 457.0f0 457.0f0 644.0f0 643.0f0 326.0f0 186.0f0 1219.0f0 241.0f0 1599.0f0 961.0f0 302.0f0 711.0f0 961.0f0 961.0f0 710.0f0 141.0f0 1504.0f0 1504.0f0))))
        (setf (slot-value this 'f_widthScale) (if (eq (slot-value this 'f_scale) 2) 1.2f0 1f0))))
  this)

    
(unless (fboundp 'jm_getFontBitmapGL_4) (defgeneric jm_getFontBitmapGL_4 (this p1 p2 p3 p4)))
(defmethod jm_getFontBitmapGL_4 ((this TrueTypeFontUtil) _gl _filename _cellSize _basicColor)
  (declare (ignorable this _gl _filename _cellSize _basicColor))
  (let (_canvasStrings _openGLCapabilities _FONT_ATLAS_512 _image _FONT_ATLAS_1024 _commonStrings)
  (declare (ignorable _canvasStrings _openGLCapabilities _FONT_ATLAS_512 _image _FONT_ATLAS_1024 _commonStrings))
    (block jreturn
        (handler-case (progn
            (if (eq (slot-value this 'f_fontImage) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
                (progn
                (setf _canvasStrings (CanvasStrings.jm_getInstance_0))
                (setf _openGLCapabilities (OpenGLCapabilities.jm_getInstance_0))
                (if (and (jm_isTextureSizeValid_1 _openGLCapabilities 1024) (eq (slot-value this 'f_scale) 2))
                    (progn
                    (setf _FONT_ATLAS_1024 "/font_1024.png")
                    (setf _image (Image.jm_createImageFromInputStream_1 (jm_getResourceAsStream_1 (ResourceUtil.jm_getInstance_0) _FONT_ATLAS_1024)))
                    (jm_setName_1 _image (slot-value _canvasStrings 'f_FONT_ATLAS))
                    (setf (slot-value this 'f_fontImage) (jm_encapsulate_1 (slot-value this 'f_preResourceImageUtil) _image)))
                    (if (jm_isTextureSizeValid_1 _openGLCapabilities 512)
                    (progn
                    (setf _FONT_ATLAS_512 "/font_512.png")
                    (setf _image (Image.jm_createImageFromInputStream_1 (jm_getResourceAsStream_1 (ResourceUtil.jm_getInstance_0) _FONT_ATLAS_512)))
                    (jm_setName_1 _image (slot-value _canvasStrings 'f_FONT_ATLAS))
                    (setf (slot-value this 'f_fontImage) (jm_encapsulate_1 (slot-value this 'f_preResourceImageUtil) _image)))
                    (progn
                    (setf _FONT_ATLAS_512 "/font_512.png")
                    (setf _image (Image.jm_createImageFromInputStream_1 (jm_getResourceAsStream_1 (ResourceUtil.jm_getInstance_0) _FONT_ATLAS_512)))
                    (jm_setName_1 _image (slot-value _canvasStrings 'f_FONT_ATLAS))
                    (setf (slot-value this 'f_fontImage) (jm_encapsulate_1 (slot-value this 'f_preResourceImageUtil) _image)))))
                (return-from jreturn (slot-value this 'f_fontImage)))
                (progn
                (return-from jreturn (slot-value this 'f_fontImage)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_EXCEPTION) _e)
            (JR.throw (JR.newException "RuntimeException"))))))))

    
(unless (fboundp 'jm_saveFontAtlasAsFile_0) (defgeneric jm_saveFontAtlasAsFile_0 (this)))
(defmethod jm_saveFontAtlasAsFile_0 ((this TrueTypeFontUtil))
  (declare (ignorable this))
  (let (_image _imageLoader _width _height _pixels _imageData _index _row)
  (declare (ignorable _image _imageLoader _width _height _pixels _imageData _index _row))
    (block jreturn
        (setf _image (jm_getFontBitmap_3 this nil (slot-value this 'f_cellSize) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))
        (setf _imageLoader (ImageLoader.jnew_0))
        (setf _width (jm_getWidth_0 _image))
        (setf _height (jm_getHeight_0 _image))
        (setf _pixels (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))
        (jm_getRGB_7 _image _pixels 0 _width 0 0 _width _height)
        (setf _imageData (EclipseImageData.jnew_4 _width _height 32 (PaletteData.jnew_3 #xFF0000 #xFF00 #xFF)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (length _pixels)) do
                (block jcontinue
            (setf (aref _pixels _index) (logand (aref _pixels _index) #xFFFFFF)))
                (setf _index (JR.i32 (+ _index 1))))))
        (progn
            (setf _row 0)
            (block jbreak (loop while (< _row _height) do
                (block jcontinue
            (jm_setPixels_5 _imageData 0 _row _width _pixels (JR.i32 (* _row _width))))
                (setf _row (JR.i32 (+ _row 1))))))
        (setf (slot-value _imageData 'f_transparentPixel) (jm_getPixel_2 _imageData 0 0))
        (setf (slot-value _imageLoader 'f_data) (vector _imageData))
        (jm_save_2 _imageLoader (JR.i32 (+ (slot-value (CommonSeps.jm_getInstance_0) 'f_PERIOD) (slot-value (CanvasStrings.jm_getInstance_0) 'f_FONT_ATLAS))) (SWT.jstatic_IMAGE_PNG)))))

    
(unless (fboundp 'jm_getFontBitmap_3) (defgeneric jm_getFontBitmap_3 (this p1 p2 p3)))
(defmethod jm_getFontBitmap_3 ((this TrueTypeFontUtil) _filename _cellSize _basicColor)
  (declare (ignorable this _filename _cellSize _basicColor))
  (let (_cellsPerRow2 _cellsPerRow3 _cellsPerRow4 _cellsPerRow5 _cellsPerRow6 _cellsPerRow7 _image _graphics _biggestHeight _bounds _x _y _index)
  (declare (ignorable _cellsPerRow2 _cellsPerRow3 _cellsPerRow4 _cellsPerRow5 _cellsPerRow6 _cellsPerRow7 _image _graphics _biggestHeight _bounds _x _y _index))
    (block jreturn
        (setf _cellsPerRow2 (JR.i32 (* (slot-value this 'f_CELLS_PER_ROW) 2)))
        (setf _cellsPerRow3 (JR.i32 (* (slot-value this 'f_CELLS_PER_ROW) 3)))
        (setf _cellsPerRow4 (JR.i32 (* (slot-value this 'f_CELLS_PER_ROW) 4)))
        (setf _cellsPerRow5 (JR.i32 (* (slot-value this 'f_CELLS_PER_ROW) 5)))
        (setf _cellsPerRow6 (JR.i32 (* (slot-value this 'f_CELLS_PER_ROW) 6)))
        (setf _cellsPerRow7 (JR.i32 (* (slot-value this 'f_CELLS_PER_ROW) 7)))
        (setf _image (Image.jm_createImageWH_2 (slot-value this 'f_textureSize) (slot-value this 'f_textureSize)))
        (setf _graphics (jm_getGraphics_0 _image))
        (jm_setColor_1 _graphics (jm_intValue_0 _basicColor))
        (setf _biggestHeight 0)
        (setf _bounds (Rectangle.jnew_3 (jm_createXY_2 (PointFactory.jm_getInstance_0) 0 0) _cellSize _cellSize))
        (setf _x 0)
        (setf _y 0)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (slot-value this 'f_size)) do
                (block jcontinue
            (setf (aref (slot-value this 'f_characterArray) 0) (jm_charAt_1 (slot-value this 'f_pattern) _index))
            (setf (aref (slot-value this 'f__characterWidth) _index) (jm_getMaxX_0 _bounds))
            (if (> (JR.i32 (- (jm_getMaxY_0 _bounds) (jm_getX_0 (jm_getPoint_0 _bounds)))) _biggestHeight)
                (progn
                (setf _biggestHeight (JR.i32 (- (jm_getMaxY_0 _bounds) (jm_getX_0 (jm_getPoint_0 _bounds)))))))
            (setf _x (JR.i32 (* (rem _index (slot-value this 'f_CELLS_PER_ROW)) _cellSize)))
            (setf _x (JR.i32 (+ _x (ash _cellSize (- (logand 1 31))))))
            (setf _x (JR.i32 (- _x (ash (aref (slot-value this 'f__characterWidth) _index) (- (logand 1 31))))))
            (setf _y (JR.i32 (- (ash _cellSize (- (logand 1 31))))))
            (if (>= _index (slot-value this 'f_CELLS_PER_ROW))
                (progn
                (setf _y (JR.i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow2)
                (progn
                (setf _y (JR.i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow3)
                (progn
                (setf _y (JR.i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow4)
                (progn
                (setf _y (JR.i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow5)
                (progn
                (setf _y (JR.i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow6)
                (progn
                (setf _y (JR.i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow7)
                (progn
                (setf _y (JR.i32 (+ _y _cellSize)))))
            (setf _y (JR.i32 (+ _y _cellSize)))
            (setf _y (JR.i32 (- _y (ash _cellSize (- (logand 2 31))))))
            (jm_drawChar_4 _graphics (aref (slot-value this 'f_characterArray) 0) _x _y 0))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _image))))

    
(unless (fboundp 'jm_getFontWidths_2) (defgeneric jm_getFontWidths_2 (this p1 p2)))
(defmethod jm_getFontWidths_2 ((this TrueTypeFontUtil) _filename _fontSize)
  (declare (ignorable this _filename _fontSize))
  (let (_commonStrings _shortPatternIndex _w _index)
  (declare (ignorable _commonStrings _shortPatternIndex _w _index))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (slot-value this 'f_size)) do
                (block jcontinue
            (setf (aref (slot-value this 'f_characterArray) 0) (jm_charAt_1 (slot-value this 'f_pattern) _index))
            (if (eq (aref (slot-value this 'f_characterArray) 0) (char-code #\ ))
                (progn
                (setf (aref (slot-value this 'f__characterWidth) _index) (JR.idiv _fontSize 4)))
                (progn
                (setf _shortPatternIndex (jm_indexOf_1 (slot-value this 'f_shortPattern) (aref (slot-value this 'f_characterArray) 0)))
                (setf _w (JR.i32 (+ (JR.d2i (/ (aref (slot-value this 'f_widthFloatArray) _shortPatternIndex) 75.0f0)) 19)))
                (setf (aref (slot-value this 'f__characterWidth) _index) _w)
                (if (or (eq (aref (slot-value this 'f_characterArray) 0) (char-code #\.)) (eq (aref (slot-value this 'f_characterArray) 0) (char-code #\1)))
                    (progn
                    (setf (aref (slot-value this 'f__characterWidth) _index) (JR.i32 (+ (aref (slot-value this 'f__characterWidth) _index) 4)))))
                (if (and (>= (aref (slot-value this 'f_characterArray) 0) (char-code #\a)) (< (aref (slot-value this 'f_characterArray) 0) (char-code #\k)))
                    (progn
                    (setf (aref (slot-value this 'f__characterWidth) _index) (JR.i32 (- (aref (slot-value this 'f__characterWidth) _index) 2)))))
                (if (and (>= (aref (slot-value this 'f_characterArray) 0) (char-code #\k)) (< (aref (slot-value this 'f_characterArray) 0) (char-code #\v)))
                    (progn
                    (setf (aref (slot-value this 'f__characterWidth) _index) (JR.i32 (- (aref (slot-value this 'f__characterWidth) _index) 4)))))
                (if (and (>= (aref (slot-value this 'f_characterArray) 0) (char-code #\v)) (< (aref (slot-value this 'f_characterArray) 0) (char-code #\z)))
                    (progn
                    (setf (aref (slot-value this 'f__characterWidth) _index) (JR.i32 (- (aref (slot-value this 'f__characterWidth) _index) 8)))))
                (if (eq (aref (slot-value this 'f_characterArray) 0) (char-code #\D))
                    (progn
                    (setf (aref (slot-value this 'f__characterWidth) _index) (JR.i32 (- (aref (slot-value this 'f__characterWidth) _index) 4)))))
                (if (and (>= (aref (slot-value this 'f_characterArray) 0) (char-code #\A)) (<= (aref (slot-value this 'f_characterArray) 0) (char-code #\Z)))
                    (progn
                    (setf (aref (slot-value this 'f__characterWidth) _index) (JR.i32 (- (aref (slot-value this 'f__characterWidth) _index) 2)))))))
            (setf (aref (slot-value this 'f__characterWidth) _index) (* (aref (slot-value this 'f__characterWidth) _index) (slot-value this 'f_widthScale))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (slot-value this 'f__characterWidth)))))
(JR.inheritStatics "TrueTypeFontUtil" "TrueTypeFontUtilBase")


(JR.classPackage "TrueTypeFontUtil" "org.allbinary.emulator.device")

