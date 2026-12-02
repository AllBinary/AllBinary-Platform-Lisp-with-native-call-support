;;;; Generated Code Do Not Modify
;;;; package org.apache.xmlrpc

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass XmlRpcException (Exception)
  ())

    
(defun XmlRpcException.jnew_2 (_code _message)
  (declare (ignorable _code _message))
  (let ((this (make-instance 'XmlRpcException)))
    (XmlRpcException.jinit_2 this _code _message)
    this))

(defun XmlRpcException.jinit_2 (this _code _message)
  (declare (ignorable this _code _message))
  (let ()
    (block jreturn
        (progn (JR.superInit "Exception" 1 this _message) nil)))
  this)
(JR.inheritStatics "XmlRpcException" "Exception")


(JR.classPackage "XmlRpcException" "org.apache.xmlrpc")

