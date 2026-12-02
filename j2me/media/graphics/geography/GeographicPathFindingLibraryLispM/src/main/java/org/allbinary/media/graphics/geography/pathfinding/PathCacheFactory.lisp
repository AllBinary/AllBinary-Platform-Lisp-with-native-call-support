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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathCacheFactory (JObject)
  ((f_basicArrayListUtil :initform nil)
   (f_hashtable :initform nil)))

(defvar PathCacheFactory.jcell_pathFactory :jnone)
(defun PathCacheFactory.jstatic_pathFactory ()
  (when (eq PathCacheFactory.jcell_pathFactory :jnone) (setf PathCacheFactory.jcell_pathFactory (PathCacheFactory.jnew_0)))
  PathCacheFactory.jcell_pathFactory)
(defun (setf PathCacheFactory.jstatic_pathFactory) (value) (setf PathCacheFactory.jcell_pathFactory value))

    
(defun PathCacheFactory.jnew_0 ()
  (let ((this (make-instance 'PathCacheFactory)))
    (PathCacheFactory.jinit_0 this)
    this))

(defun PathCacheFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  (let ()
    (block jreturn nil))
  this)

    
(defun PathCacheFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PathCacheFactory.jstatic_pathFactory)))))

    
(unless (fboundp 'jm_getSize_0) (defgeneric jm_getSize_0 (this)))
(defmethod jm_getSize_0 ((this PathCacheFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (slot-value this 'f_hashtable))))))

    
(unless (fboundp 'jm_add_2) (defgeneric jm_add_2 (this p1 p2)))
(defmethod jm_add_2 ((this PathCacheFactory) _pathId _list)
  (declare (ignorable this _pathId _list))
  (let ()
    (block jreturn
        (jm_put_2 (slot-value this 'f_hashtable) _pathId _list))))

    
(unless (fboundp 'jm_remove_1) (defgeneric jm_remove_1 (this p1)))
(defmethod jm_remove_1 ((this PathCacheFactory) _pathId)
  (declare (ignorable this _pathId))
  (let ()
    (block jreturn
        (jm_remove_1 (slot-value this 'f_hashtable) _pathId))))

    
(unless (fboundp 'jm_removeAll_0) (defgeneric jm_removeAll_0 (this)))
(defmethod jm_removeAll_0 ((this PathCacheFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (slot-value this 'f_hashtable))
        (if (> (jm_size_0 (slot-value this 'f_hashtable)) 0)
            (progn
            (JR.throw (JR.newException "Exception" "Did not clear")))))))

    
(unless (fboundp 'jm_getOrCreate_1) (defgeneric jm_getOrCreate_1 (this p1)))
(defmethod jm_getOrCreate_1 ((this PathCacheFactory) _pathIdInteger)
  (declare (ignorable this _pathIdInteger))
  (let (_listCanBeNull)
  (declare (ignorable _listCanBeNull))
    (block jreturn
        (setf _listCanBeNull (jm_get_1 (slot-value this 'f_hashtable) _pathIdInteger))
        (if (null _listCanBeNull)
            (progn
            (setf _listCanBeNull (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil)))))
        (return-from jreturn _listCanBeNull))))


(JR.classPackage "PathCacheFactory" "org.allbinary.media.graphics.geography.pathfinding")

