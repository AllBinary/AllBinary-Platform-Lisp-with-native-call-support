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

(defclass Capital (JObject)
  ((f_value :initform 0)))

    
(defun Capital.jnew_0 ()
  (let ((this (make-instance 'Capital)))
    (Capital.jinit_0 this)
    this))

(defun Capital.jinit_0 (this)
  (declare (ignorable this))
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getTotalMoney_0) (defgeneric jm_getTotalMoney_0 (this)))
(defmethod jm_getTotalMoney_0 ((this Capital))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_value)))))

    
(unless (fboundp 'jm_removeMoney_1) (defgeneric jm_removeMoney_1 (this p1)))
(defmethod jm_removeMoney_1 ((this Capital) _points)
  (declare (ignorable this _points))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_value) (JR.i32 (- (slot-value this 'f_value) _points))))))

    
(unless (fboundp 'jm_addMoney_1) (defgeneric jm_addMoney_1 (this p1)))
(defmethod jm_addMoney_1 ((this Capital) _points)
  (declare (ignorable this _points))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_value) (JR.i32 (+ (slot-value this 'f_value) _points))))))


(JR.classPackage "Capital" "org.allbinary.game.layer.capital")

