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
;;;; package org.allbinary.game.ag.layer.pickup.life

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LifeLayer (AllBinaryLayer)
  ())

    
(defun LifeLayer.jnew_0 ()
  (let ((this (make-instance 'LifeLayer)))
    (LifeLayer.jinit_0 this)
    this))

(defun LifeLayer.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryLayer" 3 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 0 0) (ViewPosition.jm_getInstanceD_0)) nil)))
  this)

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this LifeLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this LifeLayer) _lifeInterface)
  (declare (ignorable this _lifeInterface))
  (let ()
    (block jreturn
        (jm_add_1 _lifeInterface (JR.i16 1)))))
(JR.inheritStatics "LifeLayer" "AllBinaryLayer")
(JR.inheritStatics "LifeLayer" "LifeVisitorInterface")


(JR.classPackage "LifeLayer" "org.allbinary.game.ag.layer.pickup.life")

