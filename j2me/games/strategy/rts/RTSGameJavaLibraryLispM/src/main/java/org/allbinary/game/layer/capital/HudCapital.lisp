;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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
;;;; package org.allbinary.game.layer.capital

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass HudCapital (Capital)
  ((f_capitalGraphic :initform nil)))

    
(defun HudCapital.jnew_1 (_moneyGraphic)
  (declare (ignorable _moneyGraphic))
  (let ((this (make-instance 'HudCapital)))
    (HudCapital.jinit_1 this _moneyGraphic)
    this))

(defun HudCapital.jinit_1 (this _moneyGraphic)
  (declare (ignorable this _moneyGraphic))
  (JR.superInit "Capital" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_capitalGraphic) _moneyGraphic)))
  this)

    
(unless (fboundp 'jm_removeMoney_1) (defgeneric jm_removeMoney_1 (this p1)))
(defmethod jm_removeMoney_1 ((this HudCapital) _points)
  (declare (ignorable this _points))
  (let ()
    (block jreturn
        (call-next-method this _points)
        (jm_reduce_1 (slot-value this 'f_capitalGraphic) _points))))

    
(unless (fboundp 'jm_getTotalMoney_0) (defgeneric jm_getTotalMoney_0 (this)))
(defmethod jm_getTotalMoney_0 ((this HudCapital))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_get_0 (slot-value this 'f_capitalGraphic))))))

    
(unless (fboundp 'jm_addMoney_1) (defgeneric jm_addMoney_1 (this p1)))
(defmethod jm_addMoney_1 ((this HudCapital) _points)
  (declare (ignorable this _points))
  (let ()
    (block jreturn
        (call-next-method this _points)
        (jm_add_1 (slot-value this 'f_capitalGraphic) _points))))
(JR.inheritStatics "HudCapital" "Capital")


(JR.classPackage "HudCapital" "org.allbinary.game.layer.capital")

