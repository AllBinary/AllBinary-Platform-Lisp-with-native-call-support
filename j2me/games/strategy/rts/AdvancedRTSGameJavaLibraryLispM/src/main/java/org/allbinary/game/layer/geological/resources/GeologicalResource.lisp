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
;;;; package org.allbinary.game.layer.geological.resources

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeologicalResource (JObject)
  ((f_total :initform 0)
   (f_initTotal :initform 0)))

    
(defun GeologicalResource.jnew_1 (_initTotal)
  (declare (ignorable _initTotal))
  (let ((this (make-instance 'GeologicalResource)))
    (GeologicalResource.jinit_1 this _initTotal)
    this))

(defun GeologicalResource.jinit_1 (this _initTotal)
  (declare (ignorable this _initTotal))
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_initTotal) _initTotal)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GeologicalResource))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setTotal_1 this (slot-value this 'f_initTotal)))))

    
(unless (fboundp 'jm_add_1) (defgeneric jm_add_1 (this p1)))
(defmethod jm_add_1 ((this GeologicalResource) _value)
  (declare (ignorable this _value))
  (let (_max)
  (declare (ignorable _max))
    (block jreturn
        (setf _max (Integer.jstatic_MAX_VALUE))
        (if (> (JR.i32 (+ (jm_getTotal_0 this) _value)) _max)
            (progn
            (jm_setTotal_1 this _max))
            (progn
            (jm_setTotal_1 this (JR.i32 (+ (jm_getTotal_0 this) _value))))))))

    
(unless (fboundp 'jm_remove_1) (defgeneric jm_remove_1 (this p1)))
(defmethod jm_remove_1 ((this GeologicalResource) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (if (< (JR.i32 (- (jm_getTotal_0 this) _value)) 0)
            (progn
            (jm_setTotal_1 this 0))
            (progn
            (jm_setTotal_1 this (JR.i32 (- (jm_getTotal_0 this) _value))))))))

    
(unless (fboundp 'jm_getTotal_0) (defgeneric jm_getTotal_0 (this)))
(defmethod jm_getTotal_0 ((this GeologicalResource))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_total)))))

    
(unless (fboundp 'jm_setTotal_1) (defgeneric jm_setTotal_1 (this p1)))
(defmethod jm_setTotal_1 ((this GeologicalResource) _total)
  (declare (ignorable this _total))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_total) _total))))


(JR.classPackage "GeologicalResource" "org.allbinary.game.layer.geological.resources")

