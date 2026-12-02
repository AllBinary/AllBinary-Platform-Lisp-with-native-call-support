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
;;;; package org.allbinary.game.layer.geographic.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ImageMiniMapLayer (MiniMapLayer)
  ((f_image :initform nil)
   (f_anchor :initform 0)))

    
(defun ImageMiniMapLayer.jnew_2 (_geographicMapInterface _viewPosition)
  (declare (ignorable _geographicMapInterface _viewPosition))
  (let ((this (make-instance 'ImageMiniMapLayer)))
    (ImageMiniMapLayer.jinit_2 this _geographicMapInterface _viewPosition)
    this))

(defun ImageMiniMapLayer.jinit_2 (this _geographicMapInterface _viewPosition)
  (declare (ignorable this _geographicMapInterface _viewPosition))
  (let ()
    (block jreturn
        (progn (JR.superInit "MiniMapLayer" 2 this _geographicMapInterface _viewPosition)
    (setf (slot-value this 'f_image) (NullImage.jstatic_NULL_IMAGE))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT)) nil)))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this ImageMiniMapLayer))
  (declare (ignorable this))
  (let (_aWidth _aHeight)
  (declare (ignorable _aWidth _aHeight))
    (block jreturn
        (setf _aWidth (jm_getWidth_0 (slot-value this 'f_allBinaryTiledLayer)))
        (setf _aHeight (jm_getHeight_0 (slot-value this 'f_allBinaryTiledLayer)))
        (setf (slot-value this 'f_image) (PaintableToImageUtil.jm_getImage_3 (slot-value this 'f_allBinaryTiledLayer) _aWidth _aHeight)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this ImageMiniMapLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_drawImage_4 _graphics (slot-value this 'f_image) (slot-value this 'f_x) (slot-value this 'f_y) (slot-value this 'f_anchor))
        (jm_paintDots_1 this _graphics))))
(JR.inheritStatics "ImageMiniMapLayer" "MiniMapLayer")


(JR.classPackage "ImageMiniMapLayer" "org.allbinary.game.layer.geographic.map")

