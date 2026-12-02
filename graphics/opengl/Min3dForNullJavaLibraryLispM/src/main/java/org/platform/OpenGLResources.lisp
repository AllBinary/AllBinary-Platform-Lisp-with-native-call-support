;;;; Generated Code Do Not Modify
;;;; package org.platform

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLResources (JObject)
  ())

(defvar OpenGLResources.jcell_instance :jnone)
(defun OpenGLResources.jstatic_instance ()
  (when (eq OpenGLResources.jcell_instance :jnone) (setf OpenGLResources.jcell_instance (OpenGLResources.jnew_0)))
  OpenGLResources.jcell_instance)
(defun (setf OpenGLResources.jstatic_instance) (value) (setf OpenGLResources.jcell_instance value))

(defun OpenGLResources.jnew_0 ()
  (let ((this (make-instance 'OpenGLResources)))
    (OpenGLResources.jinit_0 this)
    this))

(defun OpenGLResources.jinit_0 (this)
  this)

    
(defun OpenGLResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLResources.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this OpenGLResources))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_isExcluded_1) (defgeneric jm_isExcluded_1 (this p1)))
(defmethod jm_isExcluded_1 ((this OpenGLResources) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getIdentifier_3) (defgeneric jm_getIdentifier_3 (this p1 p2 p3)))
(defmethod jm_getIdentifier_3 ((this OpenGLResources) _name _defType _defPackage)
  (declare (ignorable this _name _defType _defPackage))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_openRawResource_1) (defgeneric jm_openRawResource_1 (this p1)))
(defmethod jm_openRawResource_1 ((this OpenGLResources) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_openRawResourceFromName_1) (defgeneric jm_openRawResourceFromName_1 (this p1)))
(defmethod jm_openRawResourceFromName_1 ((this OpenGLResources) _resourceName)
  (declare (ignorable this _resourceName))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getResourceAsStream_1) (defgeneric jm_getResourceAsStream_1 (this p1)))
(defmethod jm_getResourceAsStream_1 ((this OpenGLResources) _resourceName)
  (declare (ignorable this _resourceName))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPackageName_0) (defgeneric jm_getPackageName_0 (this)))
(defmethod jm_getPackageName_0 ((this OpenGLResources))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "OpenGLResources" "org.platform")

