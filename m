Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554093;
	b=EuRa6EzlShrhFlUlpXE0VznC45pZUMHk7nkFj3NLfaAyzvbDKdCbU2oE53/QI+vHDl8e
	 S8b0w1RqShN2G9teNimzYJpPwMPDFKIHbhzwqRNvZ9OUAF9NMlPtEtSo0jyF0JyWZ/AVT
	 RtYp8IXvP+Ot+f+TsHoo+9xeeX/hZq+peGFGJu0WVQz43qp5UC6EXXle1xnn/QwUCyjjL
	 +g5x6tjWgBFz2SFnUt1YRJJIcdcfyMUQAe1JBDz3UMgRBqa2h9oMuK+eoekuJb4Rblp6G
	 KMmVTtaPXpBsoUxVUoKJvC8afbudCST+a/nYM/RyViIHX+EKtXVx5FytZD6yWmFX5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
	b=qmws1U+mLYCk02EE/hKvlOSKQfg8tLdzxTBFBhl76yF2j6RZgV/l/vYakv6nIPOFaT6n
	 bTTqu8nxnMFMytTZfvMUgO7i5t8UhKD+U6Fx6ocBeZlVYGvG6Si2D2z43jpsOiVwDK9oc
	 SghIikQFlA4uXvVDYnlu1MQCz4rB95dDhbc4xcLChqTk+XP2j5SeNo9C4FbjtsGcVo+Ps
	 HtHQJDh/JrGfyAcjEkDZ+FW0ZNPqKhbFo4nuPMgu7ZHffwKKHZmvHUTonAnG65viQN0lC
	 bsFnAt0TZQzBGBw5CGuzUZWxaHyhnPl8JUZBE/7G95t4ChNOhWCIpirr3F7kvgottVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7g5QU3L;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D917A606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D917A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7g5QU3L
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92446832f5cso11281156d6.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554092; x=1798158892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
        b=W7g5QU3LTThvBBb0JU1VOWpVcOOsqO6jQvQ7narAJF1W1UvkY2JdyHNRuBkNIfv2Lh
         ddFsK9wTfAgOPqn1l0dUyFv6Vv7oZ9Rh25z2uxBcJoVOi6s834kII1cf1hcpSeeBKynq
         ls+MaFWhNKChxOU6/+y3ltb1EnWpMOOVfWdFFC+OTRPQOCBctSuyzVwJZrQNEHySp9fD
         nU0p2o44zvDPwlcRhfhE7ERoygtVSu9JyulI4Ugaqar4RWF9mGMQnGLJbn5SrNzd+OzV
         ZnNGzdqnSByPzdRuPPm/Jqh+KNJPWSrnQykgTMLZP5KhZz61w6x/148+aHifNqUTCCVA
         QEGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554092; x=1798158892;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
        b=OT9lTP9Vxkk8QE8h3WcJ6ZKLJux3trHgSqlOxV34Y/aclebasBpXWCteugKdp5z9OM
         vjUNw5pfg3Z+bcD8at745WQIi6jWIfyRCybDYP+eEXt5bNFeRLlkz5sUvjnm5FwSHtfY
         NeK5I2ruVUhRkxSpYhvkD15CFltYsX/uzP5/k0HWJbQNw0v9uze6vgMWWL5fAJQd+NP0
         4TFW5SxpFiSvZmM68O06sreR8fPDFaEzsrRpkYPsP3sMMgQsNXG2f7uCPe94bAdhpOmk
         AfFQ0qUqdhpd+MQiGXmEShCc8YsUG/oYMOcitLVQeU/u4h+wFGbWnFWt98RdGpp9JPFS
         ya+g==
X-Forwarded-Encrypted: i=1; AL+hErFrUkdIL+M6wUxZ5zsq7/xZqC9pFUskSVcohYkGQ8DuwI9vfPtiQ9qwAFYtV9L0vmWNxf8fb7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYr85aJB706J36n38cVA/CZ9YSilfrpCZW+EbYyXppBQuW/Idw
	4VNLkItBGBGI2qNsIOqNtVu2Ra7KDwdK8vBlWJ/I2atGgMsWraOuQybw
X-Gm-Gg: AZFdTZec6EWdi+CC/sPbtjm51wRLqQVDh0gjk766KSo0Imh6y/ipBXn1jJ3fREkwX6Y
	4Y48oLM61qIZc87W7gznlBfIooxN6M94wGVB1TIDTE/vNhnfN5pvPPhv3ZkU3M+5vIZTplpZa/m
	Vc7qd9XDNcnu+8RUW11fkO8lQIdqiasZN8uUDI8waDLTfuv1+1SGinOhh43bD++3cgpO6YHAI7A
	BgV/gB3x70DbUj9oPP+AtX8J2a6DRwiKDpo9/iXC66OUD1nOHVPUa7LG2d5EcKM2TYp5SWmmYtE
	MykRkFXWbSt2DcM68LTdYYYE8xYB/Zr7vq2JDl4C5bZHeftM43OiLTdcxgVdNrrjHBpnROuJtr9
	vvYefYtJSDGbIeeQcnWPHuUvpXkfByitTZ4s0xiSh/OPvoY9bfSLH7XlztwU35TXx2ZO3EfPA0X
	Ztt/BiyPX+ALx+PzVSBuc6qMxS0Z/iqAfMxKjJVxsT+CSQLF64Bc569Z2YODYzRyXzwOUOy/zSR
	HclM8VtNQQPl3Tt70e84FmIQgoJ/idYzwoZwtCbfUqXri+rBIS0gG/Ockgu+StBIXAd/n8kps3e
	EoxTWb17V44wzcWYlVWKysmaKoU6oV9swXqpDszPCup3nbvVF3pF10UtiuOh5RRCQgFpf5wZkfi
	ZfDJXM4UL3JjrjjWsf7AfEVKRv+iHpGPBQv0VcjUSp6StFpo=
X-Received: by 2002:a05:6214:5f05:b0:923:decb:89b3 with SMTP id 6a1803df08f44-9245336f4b3mr72980596d6.22.1797554091755;
        Thu, 17 Dec 2026 16:34:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435824798sm56914146d6.32.2026.12.17.16.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:34:51 -0800 (PST)
Date: Fri, 18 Dec 2026 03:34:49 +0300
Message-ID: <68dd59dfd04fb43c61d2d1ddfbaf9984.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?Q?P=C3=A9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
In-Reply-To: <20261217164132-mutt-send-email-mst@kernel.org>
References: <20261217191106.18-1-ndokutovich@gmail.com>
 <20261217164132-mutt-send-email-mst@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 16:41:52 -0500, "Michael S. Tsirkin" <mst@redhat.com> wrote:
> And? What happens then?

Hi Michael,

The wrong offset reaches the VDUSE backend through VDUSE_IOTLB_GET_FD /
VDUSE_IOTLB_GET_FD2 and makes the backend access the wrong part of the same
backing file.

I reproduced this on an i386 kernel (7.4.0-rc7-00213-gf6d1bb828be5, same
tree with and without the fix) with a VDUSE block device and vhost-vdpa in
VA mode.  A tmpfs file contains 0xaa on page 0 and 0xbb at file offset
4 GiB; one 4 KiB page at file offset 4 GiB is mapped MAP_SHARED in the
vhost-vdpa owner (pgoff 0x100000) and registered with VHOST_IOTLB_UPDATE.
VDUSE_IOTLB_GET_FD then reports:

  before: offset 0x0, and mmap2() of the returned fd at that offset reads
          0xaa (page 0) instead of 0xbb (page at 4 GiB)
  after:  offset 0x100000000, and the same mmap2() reads 0xbb

I also mapped the returned fd MAP_SHARED with PROT_WRITE and wrote 0xcc at
the returned offset: before the fix the page at file offset 0 changed
(file low=0xcc, high=0xbb), while after the fix the page at file offset
4 GiB changed (file low=0xaa, high=0xcc).

vduse_domain_set_map() copies map_file->offset into the device IOTLB and
vduse_dev_iotlb_entry() returns it to userspace; this is the same mapping
documented for VDUSE backends in Documentation/userspace-api/vduse.rst
(iova_to_va()), where the returned fd is mapped at entry.offset.  A VDUSE
backend using the returned fd and offset therefore reads and writes the
wrong part of the backing file (4 GiB earlier in the backing file in this
test).  Both VHOST_IOTLB_UPDATE and VDUSE_IOTLB_GET_FD succeeded in both
runs.  Device reads from guest buffers can therefore silently fetch the
wrong data, and device writes can corrupt unrelated data in the file.
Eligible shared file-backed mappings whose VMA starts at a file offset of
4 GiB or more hit this in the 32-bit vhost-vdpa VA path (e.g. an owner
mapping a window into a larger shared RAM file).  Only 32-bit
kernels are affected.  I can send the small freestanding i386 reproducer
if useful.

Thanks,
Nikolai
