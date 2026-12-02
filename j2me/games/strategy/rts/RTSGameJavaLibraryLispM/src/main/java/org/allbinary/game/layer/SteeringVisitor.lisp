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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SteeringVisitor (Visitor)
  ((f_list :initform nil)))

(defun SteeringVisitor.jnew_0 ()
  (let ((this (make-instance 'SteeringVisitor)))
    (SteeringVisitor.jinit_0 this)
    this))

(defun SteeringVisitor.jinit_0 (this)
  (JR.superInit "Visitor" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_getList_0) (defgeneric jm_getList_0 (this)))
(defmethod jm_getList_0 ((this SteeringVisitor))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_list)))))
(JR.inheritStatics "SteeringVisitor" "Visitor")


(JR.classPackage "SteeringVisitor" "org.allbinary.game.layer")

