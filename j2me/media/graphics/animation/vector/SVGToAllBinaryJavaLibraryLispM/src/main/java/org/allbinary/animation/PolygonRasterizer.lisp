;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PolygonRasterizer (JObject)
  ())

(defvar PolygonRasterizer.jcell_instance :jnone)
(defun PolygonRasterizer.jstatic_instance ()
  (when (eq PolygonRasterizer.jcell_instance :jnone) (setf PolygonRasterizer.jcell_instance (PolygonRasterizer.jnew_0)))
  PolygonRasterizer.jcell_instance)
(defun (setf PolygonRasterizer.jstatic_instance) (value) (setf PolygonRasterizer.jcell_instance value))

(defun PolygonRasterizer.jnew_0 ()
  (let ((this (make-instance 'PolygonRasterizer)))
    (PolygonRasterizer.jinit_0 this)
    this))

(defun PolygonRasterizer.jinit_0 (this)
  this)

    
(defun PolygonRasterizer.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PolygonRasterizer.jstatic_instance)))))

    
(unless (fboundp 'jm_getPixelBuffer_6) (defgeneric jm_getPixelBuffer_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_getPixelBuffer_6 ((this PolygonRasterizer) _svgPath _pathX _pathY _pixelBuffer _width _height)
  (declare (ignorable this _svgPath _pathX _pathY _pixelBuffer _width _height))
  (let (_pointCount _i)
  (declare (ignorable _pointCount _i))
    (block jreturn
        (setf _pointCount (PathParser.jm_parsePath_4 _svgPath _pathX _pathY (length _pathX)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _pixelBuffer)) do
                (block jcontinue
            (setf (aref _pixelBuffer _i) #xFFFFFFFF))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_fillPolygon_7 (PolygonRasterizer.jm_getInstance_0) _pathX _pathY _pointCount _pixelBuffer _width _height #xFFFF00FF)
        (return-from jreturn _pixelBuffer))))

    
(unless (fboundp 'jm_fillPolygon_7) (defgeneric jm_fillPolygon_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_fillPolygon_7 ((this PolygonRasterizer) _polyX _polyY _numPoints _buffer _width _height _colorRGB)
  (declare (ignorable this _polyX _polyY _numPoints _buffer _width _height _colorRGB))
  (let (_fixedPoint _x _y _minY _maxY _i _scanlineX _intersectCount _next _x1 _y1 _x2 _y2 _interX _temp _j _startX _endX _rowOffset _pixelX _scanY)
  (declare (ignorable _fixedPoint _x _y _minY _maxY _i _scanlineX _intersectCount _next _x1 _y1 _x2 _y2 _interX _temp _j _startX _endX _rowOffset _pixelX _scanY))
    (block jreturn
        (if (< _numPoints 3)
            (progn
            (return-from jreturn)))
        (setf _fixedPoint (FixedPoint.jm_getInstance_0))
        (setf _x (JR.tagArray "I" (JR.newArray 0 _numPoints)))
        (setf _y (JR.tagArray "I" (JR.newArray 0 _numPoints)))
        (setf _minY _height)
        (setf _maxY 0)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _numPoints) do
                (block jcontinue
            (setf (aref _x _i) (jm_toInt_1 _fixedPoint (aref _polyX _i)))
            (setf (aref _y _i) (jm_toInt_1 _fixedPoint (aref _polyY _i)))
            (if (< (aref _y _i) _minY)
                (progn
                (setf _minY (aref _y _i))))
            (if (> (aref _y _i) _maxY)
                (progn
                (setf _maxY (aref _y _i)))))
                (setf _i (JR.i32 (+ _i 1))))))
        (if (< _minY 0)
            (progn
            (setf _minY 0)))
        (if (>= _maxY _height)
            (progn
            (setf _maxY (JR.i32 (- _height 1)))))
        (setf _scanlineX (JR.tagArray "I" (JR.newArray 0 _numPoints)))
        (progn
            (setf _scanY _minY)
            (block jbreak (loop while (<= _scanY _maxY) do
                (block jcontinue
            (setf _intersectCount 0)
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i _numPoints) do
                    (block jcontinue
                (setf _next (rem (JR.i32 (+ _i 1)) _numPoints))
                (setf _x1 (aref _x _i))
                (setf _y1 (aref _y _i))
                (setf _x2 (aref _x _next))
                (setf _y2 (aref _y _next))
                (if (or (and (< _y1 _scanY) (>= _y2 _scanY)) (and (< _y2 _scanY) (>= _y1 _scanY)))
                    (progn
                    (if (/= _y2 _y1)
                        (progn
                        (setf _interX (JR.i32 (+ _x1 (JR.idiv (JR.i32 (* (JR.i32 (- _scanY _y1)) (JR.i32 (- _x2 _x1)))) (JR.i32 (- _y2 _y1))))))
                        (setf (aref _scanlineX (prog1 _intersectCount (setf _intersectCount (JR.i32 (+ _intersectCount 1))))) _interX))))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (JR.i32 (- _intersectCount 1))) do
                    (block jcontinue
                (progn
                    (setf _j (JR.i32 (+ _i 1)))
                    (block jbreak (loop while (< _j _intersectCount) do
                        (block jcontinue
                    (if (> (aref _scanlineX _i) (aref _scanlineX _j))
                        (progn
                        (setf _temp (aref _scanlineX _i))
                        (setf (aref _scanlineX _i) (aref _scanlineX _j))
                        (setf (aref _scanlineX _j) _temp))))
                        (setf _j (JR.i32 (+ _j 1)))))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i _intersectCount) do
                    (block jcontinue
                (if (>= (JR.i32 (+ _i 1)) _intersectCount)
                    (progn
                    (return-from jbreak)))
                (setf _startX (aref _scanlineX _i))
                (setf _endX (aref _scanlineX (JR.i32 (+ _i 1))))
                (if (< _startX 0)
                    (progn
                    (setf _startX 0)))
                (if (>= _endX _width)
                    (progn
                    (setf _endX (JR.i32 (- _width 1)))))
                (setf _rowOffset (JR.i32 (* _scanY _width)))
                (progn
                    (setf _pixelX _startX)
                    (block jbreak (loop while (<= _pixelX _endX) do
                        (block jcontinue
                    (setf (aref _buffer (JR.i32 (+ _rowOffset _pixelX))) _colorRGB))
                        (setf _pixelX (JR.i32 (+ _pixelX 1)))))))
                    (setf _i (JR.i32 (+ _i 2)))))))
                (setf _scanY (JR.i32 (+ _scanY 1)))))))))

    
(unless (fboundp 'jm_main_1) (defgeneric jm_main_1 (this p1)))
(defmethod jm_main_1 ((this PolygonRasterizer) _args)
  (declare (ignorable this _args))
  (let (_width _height _pathX _pathY _pixelBuffer _svgPath)
  (declare (ignorable _width _height _pathX _pathY _pixelBuffer _svgPath))
    (block jreturn
        (setf _width 100)
        (setf _height 100)
        (setf _pathX (JR.tagArray "I" (JR.newArray 0 200)))
        (setf _pathY (JR.tagArray "I" (JR.newArray 0 200)))
        (setf _pixelBuffer (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))
        (setf _svgPath "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
        (jm_getPixelBuffer_6 (PolygonRasterizer.jm_getInstance_0) _svgPath _pathX _pathY _pixelBuffer _width _height))))


(JR.classPackage "PolygonRasterizer" "org.allbinary.animation")

