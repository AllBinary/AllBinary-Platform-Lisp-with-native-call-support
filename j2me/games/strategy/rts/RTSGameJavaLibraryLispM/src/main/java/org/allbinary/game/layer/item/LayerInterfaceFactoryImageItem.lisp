;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer.item

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LayerInterfaceFactoryImageItem (ABCustomImageItem)
  ((f_animationArray :initform nil)
   (f_layerInterfaceFactoryInterface :initform nil)))

    
(defun LayerInterfaceFactoryImageItem.jnew_7 (_label _img _layout _altText _basicColor _animationArray _layerInterfaceFactoryInterface)
  (declare (ignorable _label _img _layout _altText _basicColor _animationArray _layerInterfaceFactoryInterface))
  (let ((this (make-instance 'LayerInterfaceFactoryImageItem)))
    (LayerInterfaceFactoryImageItem.jinit_7 this _label _img _layout _altText _basicColor _animationArray _layerInterfaceFactoryInterface)
    this))

(defun LayerInterfaceFactoryImageItem.jinit_7 (this _label _img _layout _altText _basicColor _animationArray _layerInterfaceFactoryInterface)
  (declare (ignorable this _label _img _layout _altText _basicColor _animationArray _layerInterfaceFactoryInterface))
  (let ()
    (block jreturn
        (progn (JR.superInit "ABCustomImageItem" 6 this _label _img _layout _altText _basicColor 0)
    
     nil)
        (setf (slot-value this 'f_animationArray) _animationArray)
        (setf (slot-value this 'f_layerInterfaceFactoryInterface) _layerInterfaceFactoryInterface)))
  this)

    
(unless (fboundp 'jm_getLayerInterfaceFactoryInterface_0) (defgeneric jm_getLayerInterfaceFactoryInterface_0 (this)))
(defmethod jm_getLayerInterfaceFactoryInterface_0 ((this LayerInterfaceFactoryImageItem))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_layerInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this LayerInterfaceFactoryImageItem) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (call-next-method this _graphics _x _y)
        (progn
            (setf _index (length (slot-value this 'f_animationArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_paintXY_3 (aref (slot-value this 'f_animationArray) _index) _graphics _x _y))))))))
(JR.inheritStatics "LayerInterfaceFactoryImageItem" "ABCustomImageItem")


(JR.classPackage "LayerInterfaceFactoryImageItem" "org.allbinary.game.layer.item")

