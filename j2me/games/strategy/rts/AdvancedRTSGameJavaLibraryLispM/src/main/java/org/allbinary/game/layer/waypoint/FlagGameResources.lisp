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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass FlagGameResources (BasicGameResources)
  ((f_NAME :initform nil)
   (f_RESOURCE_ICON_ANIMATION :initform nil)
   (f_RESOURCE_ICON_BUILD :initform nil)
   (f_RESOURCE_ICON :initform nil)
   (f_ICON_SIZE :initform nil)))

(defvar FlagGameResources.jcell_ICON :jnone)
(defun FlagGameResources.jstatic_ICON ()
  (when (eq FlagGameResources.jcell_ICON :jnone) (setf FlagGameResources.jcell_ICON "_icon"))
  FlagGameResources.jcell_ICON)
(defun (setf FlagGameResources.jstatic_ICON) (value) (setf FlagGameResources.jcell_ICON value))

(defvar FlagGameResources.jcell_BUILD :jnone)
(defun FlagGameResources.jstatic_BUILD ()
  (when (eq FlagGameResources.jcell_BUILD :jnone) (setf FlagGameResources.jcell_BUILD "_build"))
  FlagGameResources.jcell_BUILD)
(defun (setf FlagGameResources.jstatic_BUILD) (value) (setf FlagGameResources.jcell_BUILD value))

(defvar FlagGameResources.jcell_DESTROY :jnone)
(defun FlagGameResources.jstatic_DESTROY ()
  (when (eq FlagGameResources.jcell_DESTROY :jnone) (setf FlagGameResources.jcell_DESTROY "_destroy"))
  FlagGameResources.jcell_DESTROY)
(defun (setf FlagGameResources.jstatic_DESTROY) (value) (setf FlagGameResources.jcell_DESTROY value))

(defvar FlagGameResources.jcell_ICON_BUILD :jnone)
(defun FlagGameResources.jstatic_ICON_BUILD ()
  (when (eq FlagGameResources.jcell_ICON_BUILD :jnone) (setf FlagGameResources.jcell_ICON_BUILD (JR.concat "_icon" (FlagGameResources.jstatic_BUILD))))
  FlagGameResources.jcell_ICON_BUILD)
(defun (setf FlagGameResources.jstatic_ICON_BUILD) (value) (setf FlagGameResources.jcell_ICON_BUILD value))

    
(defun FlagGameResources.jnew_0 ()
  (let ((this (make-instance 'FlagGameResources)))
    (FlagGameResources.jinit_0 this)
    this))

(defun FlagGameResources.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicGameResources" 0 this)
    (setf (slot-value this 'f_NAME) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON_ANIMATION) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON_BUILD) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ICON_SIZE) "_64_by_64.png")
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_append_2) (defgeneric jm_append_2 (this p1 p2)))
(defmethod jm_append_2 ((this FlagGameResources) _ROOT _sizeString)
  (declare (ignorable this _ROOT _sizeString))
  (let (_string)
  (declare (ignorable _string))
    (block jreturn
        (call-next-method this _ROOT _sizeString)
        (setf _string (jm_getName_0 (GameGraphicsResourceUtil.jm_getInstance_0)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (FlagGameResources.jstatic_DESTROY))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _sizeString)
        (setf (slot-value this 'f_RESOURCE_DESTROY) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (FlagGameResources.jstatic_ICON))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _ROOT)
        (setf (slot-value this 'f_RESOURCE_ICON_ANIMATION) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (FlagGameResources.jstatic_ICON))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (slot-value this 'f_ICON_SIZE))
        (setf (slot-value this 'f_RESOURCE_ICON) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (FlagGameResources.jstatic_ICON_BUILD))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (slot-value this 'f_ICON_SIZE))
        (setf (slot-value this 'f_RESOURCE_ICON_BUILD) (JR.toString (BasicGameResources.jstatic_stringBuffer))))))
(JR.inheritStatics "FlagGameResources" "BasicGameResources")


(JR.classPackage "FlagGameResources" "org.allbinary.game.layer.waypoint")

