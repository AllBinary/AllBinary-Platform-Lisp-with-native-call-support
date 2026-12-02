;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass DisposalUtil (JObject)
  ((f_commonStrings :initform nil)))

(defvar DisposalUtil.jcell_instance :jnone)
(defun DisposalUtil.jstatic_instance ()
  (when (eq DisposalUtil.jcell_instance :jnone) (setf DisposalUtil.jcell_instance (DisposalUtil.jnew_0)))
  DisposalUtil.jcell_instance)
(defun (setf DisposalUtil.jstatic_instance) (value) (setf DisposalUtil.jcell_instance value))

(defun DisposalUtil.jnew_0 ()
  (let ((this (make-instance 'DisposalUtil)))
    (DisposalUtil.jinit_0 this)
    this))

(defun DisposalUtil.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(defun DisposalUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (DisposalUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_disposeImage_1) (defgeneric jm_disposeImage_1 (this p1)))
(defmethod jm_disposeImage_1 ((this DisposalUtil) _image)
  (declare (ignorable this _image))
  (let (_mutableImage)
  (declare (ignorable _mutableImage))
    (block jreturn
        (if (null _image)
            (progn
            (return-from jreturn)))
        (if (jm_isMutable_0 _image)
            (progn
            (setf _mutableImage _image)
            (jm_disposeResource_1 this (jm_getImage_0 _mutableImage)))
            (progn
            nil)))))

    
(unless (fboundp 'jm_disposeResource_1) (defgeneric jm_disposeResource_1 (this p1)))
(defmethod jm_disposeResource_1 ((this DisposalUtil) _resource)
  (declare (ignorable this _resource))
  (let ()
    (block jreturn
        (if (not (jm_isDisposed_0 _resource))
            (progn
            (JR.println (JR.str (slot-value (slot-value this 'f_commonStrings) 'f_CLOSE)))
            (jm_dispose_0 _resource))))))


(JR.classPackage "DisposalUtil" "org.allbinary")

