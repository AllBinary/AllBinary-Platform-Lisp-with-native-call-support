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
;;;; package org.allbinary.data.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;J2ME
(defclass ResourceUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar ResourceUtil.jcell_instance :jnone)
(defun ResourceUtil.jstatic_instance ()
  (when (eq ResourceUtil.jcell_instance :jnone) (setf ResourceUtil.jcell_instance (ResourceUtil.jnew_0)))
  ResourceUtil.jcell_instance)
(defun (setf ResourceUtil.jstatic_instance) (value) (setf ResourceUtil.jcell_instance value))

    
(defun ResourceUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ResourceUtil.jstatic_instance)))))

    
(defun ResourceUtil.jnew_0 ()
  (let ((this (make-instance 'ResourceUtil)))
    (ResourceUtil.jinit_0 this)
    this))

(defun ResourceUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_setLoadingPaths_2) (defgeneric jm_setLoadingPaths_2 (this p1 p2)))
(defmethod jm_setLoadingPaths_2 ((this ResourceUtil) _path _ext)
  (declare (ignorable this _path _ext))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED) this "setLoadingPaths"))))

    
(unless (fboundp 'jm_getResourceAsStream_1) (defgeneric jm_getResourceAsStream_1 (this p1)))
(defmethod jm_getResourceAsStream_1 ((this ResourceUtil) _resource)
  (declare (ignorable this _resource))
  (let (_inputStream _stringMaker _index _resourcePath _RES _COLON _RESOURCE_STRING)
  (declare (ignorable _inputStream _stringMaker _index _resourcePath _RES _COLON _RESOURCE_STRING))
    (block jreturn
        (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resource))
        (if (null _inputStream)
            (progn
            (setf _inputStream (jm_getResourceAsStreamAtStart_2 this _resource 2))
            (if (null _inputStream)
                (progn
                (setf _inputStream (jm_getResourceAsStreamAtStart_2 this _resource 1))
                (if (null _inputStream)
                    (progn
                    (setf _stringMaker (StringMaker.jnew_0))
                    (setf _index (JR.lastIndexOf _resource (char-code #\/)))
                    (setf _resourcePath (JR.substring _resource (JR.i32 (+ _index 1))))
                    (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resourcePath))
                    (if (null _inputStream)
                        (progn
                        (setf _resourcePath (JR.substring _resource _index))
                        (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resourcePath))
                        (if (null _inputStream)
                            (progn
                            (setf _RES "res")
                            (setf _resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 _stringMaker _RES) (JR.substring _resource _index))))
                            (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resourcePath))
                            (if (null _inputStream)
                                (progn
                                (jm_delete_2 _stringMaker 0 (jm_length_0 _stringMaker))
                                (setf _resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 _stringMaker "/") _RES) (JR.substring _resource _index))))
                                (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resourcePath))
                                (setf _COLON (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON))
                                (if (null _inputStream)
                                    (progn
                                    (jm_delete_2 _stringMaker 0 (jm_length_0 _stringMaker))
                                    (setf _resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 _stringMaker _RES) _COLON) (JR.substring _resource _index))))
                                    (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resourcePath))
                                    (if (null _inputStream)
                                        (progn
                                        (jm_delete_2 _stringMaker 0 (jm_length_0 _stringMaker))
                                        (setf _resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 _stringMaker _RES) _COLON) (JR.substring _resource (JR.i32 (+ _index 1))))))
                                        (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resourcePath))
                                        (if (null _inputStream)
                                            (progn
                                            (setf _RESOURCE_STRING "resource")
                                            (jm_delete_2 _stringMaker 0 (jm_length_0 _stringMaker))
                                            (setf _resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 _stringMaker _RESOURCE_STRING) _COLON) (JR.substring _resource _index))))
                                            (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resourcePath))
                                            (if (null _inputStream)
                                                (progn
                                                (jm_delete_2 _stringMaker 0 (jm_length_0 _stringMaker))
                                                (setf _resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 _stringMaker _RESOURCE_STRING) _COLON) (JR.substring _resource (JR.i32 (+ _index 1))))))
                                                (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resourcePath))
                                                (if (null _inputStream)
                                                    (progn
                                                    (jm_delete_2 _stringMaker 0 (jm_length_0 _stringMaker))
                                                    (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 _stringMaker "Unable to obtain: ") _resource))))))))))))))))))))))))))
        (return-from jreturn _inputStream))))

    
(unless (fboundp 'jm_getResourceAsStreamAtStart_2) (defgeneric jm_getResourceAsStreamAtStart_2 (this p1 p2)))
(defmethod jm_getResourceAsStreamAtStart_2 ((this ResourceUtil) _resource _startIndex)
  (declare (ignorable this _resource _startIndex))
  (let (_stringMaker _index _resourcePath _inputStream)
  (declare (ignorable _stringMaker _index _resourcePath _inputStream))
    (block jreturn
        (setf _stringMaker (StringMaker.jnew_0))
        (setf _index (JR.indexOf _resource (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)))
        (setf _resourcePath (JR.substring _resource (JR.i32 (+ _index _startIndex))))
        (setf _inputStream (jm_getResourceAsStream_1 (JR.className _resource) _resourcePath))
        (if (not (null _inputStream))
            (progn
            (return-from jreturn _inputStream)))
        (return-from jreturn _inputStream))))

    
(unless (fboundp 'jm_addResource_2) (defgeneric jm_addResource_2 (this p1 p2)))
(defmethod jm_addResource_2 ((this ResourceUtil) _resource _value)
  (declare (ignorable this _resource _value))
  (let ()
    (block jreturn nil)))


(JR.classPackage "ResourceUtil" "org.allbinary.data.resource")

