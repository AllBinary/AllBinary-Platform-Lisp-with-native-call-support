;;;; Generated Code Do Not Modify
;;;; package javax.microedition.khronos.egl

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass EGLConfig (JObject)
  ())

    
(defun EGLConfig.jnew_0 ()
  (let ((this (make-instance 'EGLConfig)))
    (EGLConfig.jinit_0 this)
    this))

(defun EGLConfig.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException"))))
  this)


(JR.classPackage "EGLConfig" "javax.microedition.khronos.egl")

