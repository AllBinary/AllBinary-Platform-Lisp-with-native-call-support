;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BasicGeographicMapExtractedPathCacheFactory (BaseBasicArrayListCache)
  ((f_maxConcurrentPaths :initform 0)
   (f_maxPaths :initform 0)))

(defvar BasicGeographicMapExtractedPathCacheFactory.jcell_instance :jnone)
(defun BasicGeographicMapExtractedPathCacheFactory.jstatic_instance ()
  (when (eq BasicGeographicMapExtractedPathCacheFactory.jcell_instance :jnone) (setf BasicGeographicMapExtractedPathCacheFactory.jcell_instance (BasicGeographicMapExtractedPathCacheFactory.jnew_0)))
  BasicGeographicMapExtractedPathCacheFactory.jcell_instance)
(defun (setf BasicGeographicMapExtractedPathCacheFactory.jstatic_instance) (value) (setf BasicGeographicMapExtractedPathCacheFactory.jcell_instance value))

    
(defun BasicGeographicMapExtractedPathCacheFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (BasicGeographicMapExtractedPathCacheFactory.jstatic_instance)))))

    
(defun BasicGeographicMapExtractedPathCacheFactory.jnew_0 ()
  (let ((this (make-instance 'BasicGeographicMapExtractedPathCacheFactory)))
    (BasicGeographicMapExtractedPathCacheFactory.jinit_0 this)
    this))

(defun BasicGeographicMapExtractedPathCacheFactory.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BaseBasicArrayListCache" 0 this)
    
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this BasicGeographicMapExtractedPathCacheFactory) _maxConcurrentPaths _maxPaths)
  (declare (ignorable this _maxConcurrentPaths _maxPaths))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (if (/= _maxConcurrentPaths (slot-value this 'f_maxConcurrentPaths))
            (progn
            (progn
                (setf _index _maxConcurrentPaths)
                (block jbreak (loop while (>= _index (slot-value this 'f_maxConcurrentPaths)) do
                    (block jcontinue
                (jm_add_1 (slot-value this 'f_list) (BasicArrayListS.jnew_1 _maxPaths)))
                    (setf _index (JR.i32 (- _index 1))))))
            (setf (slot-value this 'f_maxConcurrentPaths) _maxConcurrentPaths)))
        (setf (slot-value this 'f_maxPaths) _maxPaths))))

    
(unless (fboundp 'jm_getPath_0) (defgeneric jm_getPath_0 (this)))
(defmethod jm_getPath_0 ((this BasicGeographicMapExtractedPathCacheFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (> (jm_size_0 (slot-value this 'f_list)) 0)
            (progn
            (return-from jreturn (jm_removeAt_1 (slot-value this 'f_list) 0)))
            (progn
            (return-from jreturn (BasicArrayListS.jnew_1 (slot-value this 'f_maxPaths))))))))

    
(unless (fboundp 'jm_release_1) (defgeneric jm_release_1 (this p1)))
(defmethod jm_release_1 ((this BasicGeographicMapExtractedPathCacheFactory) _list)
  (declare (ignorable this _list))
  (let ()
    (block jreturn
        (jm_clear_0 _list)
        (jm_add_1 (slot-value this 'f_list) _list))))
(JR.inheritStatics "BasicGeographicMapExtractedPathCacheFactory" "BaseBasicArrayListCache")


(JR.classPackage "BasicGeographicMapExtractedPathCacheFactory" "org.allbinary.media.graphics.geography.pathfinding")

