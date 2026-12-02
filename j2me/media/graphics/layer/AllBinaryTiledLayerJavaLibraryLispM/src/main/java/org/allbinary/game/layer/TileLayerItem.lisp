;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TileLayerItem (ABCustomItem)
  ((f_tiledLayer :initform nil)))

    
(defun TileLayerItem.jnew_6 (_label _tiledLayer _layout _altText _backgroundBasicColor _foregroundBasicColor)
  (declare (ignorable _label _tiledLayer _layout _altText _backgroundBasicColor _foregroundBasicColor))
  (let ((this (make-instance 'TileLayerItem)))
    (TileLayerItem.jinit_6 this _label _tiledLayer _layout _altText _backgroundBasicColor _foregroundBasicColor)
    this))

(defun TileLayerItem.jinit_6 (this _label _tiledLayer _layout _altText _backgroundBasicColor _foregroundBasicColor)
  (declare (ignorable this _label _tiledLayer _layout _altText _backgroundBasicColor _foregroundBasicColor))
  (let ()
    (block jreturn
        (progn (JR.superInit "ABCustomItem" 3 this _label _backgroundBasicColor _foregroundBasicColor)
     nil)
        (setf (slot-value this 'f_tiledLayer) _tiledLayer)))
  this)

    
(unless (fboundp 'jm_setOwner_1) (defgeneric jm_setOwner_1 (this p1)))
(defmethod jm_setOwner_1 ((this TileLayerItem) _owner)
  (declare (ignorable this _owner))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getMinimumWidth_0) (defgeneric jm_getMinimumWidth_0 (this)))
(defmethod jm_getMinimumWidth_0 ((this TileLayerItem))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (slot-value this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getMinimumHeight_0) (defgeneric jm_getMinimumHeight_0 (this)))
(defmethod jm_getMinimumHeight_0 ((this TileLayerItem))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (slot-value this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getMinContentHeight_0) (defgeneric jm_getMinContentHeight_0 (this)))
(defmethod jm_getMinContentHeight_0 ((this TileLayerItem))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (slot-value this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getMinContentWidth_0) (defgeneric jm_getMinContentWidth_0 (this)))
(defmethod jm_getMinContentWidth_0 ((this TileLayerItem))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (slot-value this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getPrefContentHeight_1) (defgeneric jm_getPrefContentHeight_1 (this p1)))
(defmethod jm_getPrefContentHeight_1 ((this TileLayerItem) _width)
  (declare (ignorable this _width))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (slot-value this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getPrefContentWidth_1) (defgeneric jm_getPrefContentWidth_1 (this p1)))
(defmethod jm_getPrefContentWidth_1 ((this TileLayerItem) _height)
  (declare (ignorable this _height))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (slot-value this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this TileLayerItem) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let ()
    (block jreturn
        (jm_setPosition_3 (slot-value this 'f_tiledLayer) _x _y (jm_getZP_0 (slot-value this 'f_tiledLayer)))
        (jm_paint_1 (slot-value this 'f_tiledLayer) _graphics))))

    
(unless (fboundp 'jm_paintUnselected_3) (defgeneric jm_paintUnselected_3 (this p1 p2 p3)))
(defmethod jm_paintUnselected_3 ((this TileLayerItem) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getLabel_0) (defgeneric jm_getLabel_0 (this)))
(defmethod jm_getLabel_0 ((this TileLayerItem))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))
(JR.inheritStatics "TileLayerItem" "ABCustomItem")
(JR.inheritStatics "TileLayerItem" "ABCustomItemInterface")


(JR.classPackage "TileLayerItem" "org.allbinary.game.layer")

