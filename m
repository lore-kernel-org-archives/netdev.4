Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259044;
	b=HDcTGdxbQO8x6KD0Wt8gdhxpJqNn4nxNXuMj33n8e6o1BYZMD//QtZQLiKltF1q370LQ
	 smg6ikQvGGdmKUCV2YCDUQ4sHe1Q0ANBdEW/maYvGzWkV88yOov5F3cwioEXPPQcldwU/
	 gSGM2eVFgS5BoAaaqBmeKwHhs4gC5fNafbIGPTfytRzeBAH5jZv/8Puhk797QQSI8G4Rn
	 zgheKz7vCW/BO5ht9hU1hqhKt1rlSXgtnPaIIA/8JPIUOMEowx7UJUq/xdrstNrqdUSbF
	 AaUBVlgen2YTISkrd7XQ1IKCsN1UFEMcG6jt1hwcdhWPY8hABtwq7PBVBbyubgmvObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259044;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=OTRU4lcXHZol6fOAhKTzbUFsfV3du70jy4Cf7gTS2ro/Y067dXM497tArSJNbwj6lNKl
	 UaPP5moiXrVtEakR6uIzjPMtQuxvfUBb9hwkhQ4PppazL7LGL9ZkWuE7UalaHKVX95W6R
	 58/i5uSGlOBL/pdMw0xASJjQfuJydWJ6IEKsQG65GdUlzE4qwMra41rWIyQyFcoz1KlC3
	 YGHFLAfSA+Y9AkDDStqAtIvt7LsN0kuS3jn9WZwDYwe0chfU8xllkIY3b9vDLp06RHAV+
	 QndGRQLdAonJnDSVz2j55Hi8pbKtp1f61Bzbxl2cPmVtHSUbEKCtl6PLIFLz6R/mWjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Wdm61sni;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gUIZ0mb8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B705606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B705606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Wdm61sni;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gUIZ0mb8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796259042;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=Wdm61sniU2bWTb319ELx/yODhO2PsT7uIoL4l7FJGL91tsEbvGEVtvO1Mz7m05MJNoCacQ
	2ySgjrQS1G8MyKQET0uT1PVW4U4/g4xvyJ3OYAxXxUgtvQVZfm7fKcPJQz/Qn9Kq6P0JpQ
	2f9y/VsJa/Uw2JTFsnjqIYaghDZJ6hw=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-654-Wv5A2f_dPa2QBdobKyXXgA-1; Thu, 3 Dec 2026 00:50:40 +0000
X-MC-Unique: Wv5A2f_dPa2QBdobKyXXgA-1
X-Mimecast-MFC-AGG-ID: Wv5A2f_dPa2QBdobKyXXgA_1796259039
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so114798305e9.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796259039; x=1796863839; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
        b=gUIZ0mb8F0YJcZBkD3jQ8pu7YISsK7FYcq1nYNKzuWnXe3FJw0JOV+P6V4MigxkEyI
         hbSol5YV2LM60pgr1ilbSTOUlQHLAsHS2Nm+TI06lzyqI8Q4qJoURjGmXUakKP927DP9
         26HDnR/xZ0jvrXALlt6UeaBC8n7OUZUlepBSX3nMxaHx+MoBSb8kcWePXQqFjPpufLyF
         lamNlUgDAuS/RMlRSt4FBnESKJfo4Gi9eK+pQeXwm3OWf0U1vV/q3OJNjko+a62i0t4V
         fFaPTqUXylR3yaTDYIK0g+BTrf+Ta3zcpRPrZI+ZVdVFzTQWgF1Sc/Z4mXvyEA+8oGH6
         mIuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259039; x=1796863839;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
        b=FnkeyDTjUCg8UIcDauaIhIyoBq4n2rOnfhfFzNqXO2AOhCy6YajpwmvsZtngf1JKS/
         BAKnKdyKR2ZfYbN2YQwxDCkDYGlV2xNV4GOoldmYoZcpzQkwuVPrI58r72I/I5Xs028H
         8U95Qk2jr8BuCvCCIht5DF4gDwWwSENScph2srJHyY8NCWatFnb2jnzcjgFvRRrUGBsm
         yhJf8Kikrno+L4XoT0MgBqHmJdCSlzfboS/tHkX7nAc+f9nS1VQH1JWR4r3qmDsYH4j+
         WaeR9icfyqk/1LHe4Yiinjp6lUb9m4JPos1SuiiawgExIiyeYt5SGYYRtEgS3f1qSFFL
         UFVw==
X-Forwarded-Encrypted: i=1; AL+hErGMvwUZrr2ZU7G3kOiXZSO3Ebgr/9dEsDjRxMiY6765sXi89RktqvoD7O8IaTxNeRsT1W91rHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z84WsCWuYk1ExRCNrSkTshpaI2eqvplHGPNS5xqpbZp/nt+QKBl
	nWThJKeuQwHnWfG1lqk+t3xg15Cx/l9Q53h3d05LeBym3zcBvF9J2NxcKgwjMO1pxCfGUgWNsjc
	jp694ALZBMP9i8X8Up4ufbaeDxAsm2axEFMQNxlKthm7kW6YvtiNzzwgbvg==
X-Gm-Gg: AZFdTZfPfPQ8FmRcqjRQbDAOSjtXWjdJ/X97bxrMgvveOXDphzVqkUYKsF/L5r2nXeb
	fCoTN0U+R1Ji68hXZ/qomnrRIgPnHeUuhi4Dxf3fdPibEqJYOpCefGRUgtt0+Z+tm5TsEaw7PmL
	vTjFW8If1iMNX5nK1o7OewvTkkalxJxQikwzWfOKB8KgBkrx20uL2fhIarc9nQlqNrWQek59B0m
	3bkz+6bcyQwZ1JBOFoxBv0jsrkZnB0UmOETWLN5Jl3PhZZxns9PdNH5n3hqOjprjm6LgqS3HvE1
	nPh1+bmTTNaxphLuoMeFcUOQCKPg20uwvvgjNz+ker321q/yS1lyhlm+yNkbLJa9NfDgFuTqE1E
	UDUaqukIenH/ih/1uYNwlEJab5I9RtACUKD7LCiXyZg==
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265785e9.11.1796259039119;
        Wed, 02 Dec 2026 16:50:39 -0800 (PST)
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265525e9.11.1796259038581;
        Wed, 02 Dec 2026 16:50:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm29315715e9.6.2026.12.02.16.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:50:37 -0800 (PST)
Date: Wed, 2 Dec 2026 19:50:35 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bioloidgp@gmail.com, eperezma@redhat.com, fadouse@pm.me,
	jasowangio@gmail.com, minki@morningstarsec.dev, mst@redhat.com,
	stable@vger.kernel.org
Subject: [GIT PULL] vhost: bugfix
Message-ID: <20261202195035-mutt-send-email-mst@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mutt-Fcc: =sent

The following changes since commit b31ad78b6fc87209556621f615020fc02390f005:

  virtio: Release the OF node when unregistering the device (2026-11-30 10:39:43 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

----------------------------------------------------------------
vhost: bugfix

Another high priority bugfix. Working on more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Michael S. Tsirkin (2):
      Revert "vhost: split out-of-order used ring batches at every wrap"
      vhost: reject used ring batches larger than the ring

 drivers/vhost/vhost.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)
