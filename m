Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666595;
	b=xwFz7ypPdlEjUnCbZ4PHzrf/l3ut0RUbruJQvzu8dVEhIh2JBfbhjHWlR8Bmuk8rHI9q
	 rfG5pK0rA2MUymT0P2x4vY09hl6P72VO3irRwOf+eX4SwfNq0FjV06qj+voHFdtgYzTzQ
	 Ds46KoDdohFRatpPwbVldCrzVErQXANnIyvrTWAl9I5P3hX8XIUj/m3yf4AJC9KA9nK12
	 StFRfyAjNx0K/fahgRE5iZFAVUma8jp6Rdfgc7hxNkygkRChoqVFbTE0rMdEBYJ61nt4L
	 DQcyOzJqoQi1r+NnsH3Gp4BoxBFobwVTIKqzbb3sLPmY8+EMLTV74bI9SQN0M7vdGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666595;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=Ec6vVcNx00yUNnIdKWw5Bb92DWEeFeGqxejWVthZTUOWMAbH/xPk3oQt0RS567emhbpj
	 zk6PAFdUc1oHsJhYQmTcgQ9kDL6EjxNvugcekyPUJReDQpOpBRNcTEvdUais6ErMMp8Bl
	 y7bHEwI8FrUDfLjaEsAIx+mhXijalGtp4/Y+yar0FfMcjGLhKbqS2+OOJuM2nhX3dbH5x
	 omcCF7VKe5swcRvphhen+5f8qwAWiTURttleyExD73GlgLZYbE4maiGBJCiyoJdkgtjuV
	 gLc55ByCZv1u/PJkbUsuNtfABxO96toy5gHglfZqehbAL+e32UD5j1LzK3jo4En03Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IeYfL583;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q4qpPSHi;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5EE606A687
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5EE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IeYfL583;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q4qpPSHi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798666594;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=IeYfL5834sfoy6eRYuGIpB0e0Is5OanpSEXlKgYXl32o5RlB3iCovJsXTQK6DPq3/skNze
	bXl/tjB5p5BmDlZGKJ95Y7zQgskfcgE0Jy94UTrr0plsd0+nsSK3dGGO02aOdAEk6q4oXP
	Q1w/MLopagVSs9gOyc6I/YyWrXhCU9g=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-556-7rAzYJ0LM3mZA1G29l--ow-1; Wed, 30 Dec 2026 21:36:30 +0000
X-MC-Unique: 7rAzYJ0LM3mZA1G29l--ow-1
X-Mimecast-MFC-AGG-ID: 7rAzYJ0LM3mZA1G29l--ow_1798666590
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so99542325e9.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798666589; x=1799271389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
        b=q4qpPSHigbh9wxUeP3X4KHjIxkaiTuEmx85VM+xr+bzf1WRx9zhT3D0k0juFrnCgJp
         8/Rvu3qdF4sXVCoa4H9CdjwchPaWKqcwUcrliD8G4N1K+2Q0bf7tpDvc30IY2beGL/aF
         RCk1itPvCXGls29ew9Bb368KHEmtLOABXbsTt2xFmH4zDOCcH7ZPqmwXUfr40hLWV8yM
         3zOskzAxUGqOy78waSR6n+NWdTvh8qRbcKqf8hVLqNgbBOoCqkywgeJKs6dBsnFIs08i
         Rn5BtXd7QdCnA+qRa4/ELCGJlka0fugVeXe+1GeKYjf3SgpPV+ClX/Goelv8rqphhXev
         Ynjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666589; x=1799271389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
        b=VaC2ofcfwIxveV5mZhF7w+i2evIEiHdu6UepOQjrq6EhMdyOz5Sbepj11mFX4pie6z
         hVFlDOqJWjCMedODQb7eCJt3WFJW0N7IWRCP57o3Zt54+3UAG4MGW6WBed8iA5gUxKdS
         MiAY/MT0w03jtK++sbn1Wt3CmsqP8Lmpp9ANDBNpQsxTYa+Fc1ztfmDTTtz42RBkv2m1
         S9SkaTMJCblhSUnkot/2J+IF1x1dfpyOkOPxu46f6JRrqQ4ohZHc8s831kdBRD8EzyVr
         152JBoezdow11SGEXesy1wPvR5b+iHGJQTiejZesYht5TUfHNFRRNNp0cz1zc62ybRzl
         9Haw==
X-Forwarded-Encrypted: i=1; AL+hErE+B4V7iywPv8PhGggyt3Try+58gxBcyILImEkdmILFVyHo96x7NO8Zbo989KSv6oeom8Ajcl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZOZFr60LCR2k3gImW1gV02qt+JBiUQzQvcVCjQt6DkAZ8cOmx
	TduUCWMB5SeGka+73oWrwJdlQ1bneXn5UhKxc24/HLDFIineXWgoHl667hOp/T5xcZen1pVez2A
	vrXp/ibYevL2uD/GjrmSNEvUzifisUyxY3fZbko6Ek6SQgDOH4aa7qZzRQw==
X-Gm-Gg: AZFdTZcqJMTxPD8TzbhNuZ/fZ5HiVu0yx6FALOjRHqAgtSLN3kGPeDs74dGkc035BvF
	Liuy5as0wilRvR8KbxBPLfJWKYsX5eoojbQYA8qh+YJrIye+OoGjLojtzrcdFuBhFunC8IWcRdY
	fq5iZdnqTCT90+3UYxkX+lRROmTggFzw7MRo/MdYImJ5FsVOROk1xjj2sxO81C+aOSqh3rhh8T9
	Yi+xQdfX/YP1unXMZi7FipQCxAdGNzCg4G+MIs7b7Dt9KK7MQrbXooB+mt3GqrPjJZo/BWaetr2
	q/itccIhuM8U+c95Cp9k692Yfy6rl+7W3dFRcKGNtK2kS8gx6hqMcPdOvEXSsQdrh2ap7PatAnw
	phwHLrBu7lQeZlQDS4e4U3Dtxi5HleXweUHM/1tIuvGEFGTqsYsxz
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429635e9.6.1798666589483;
        Wed, 30 Dec 2026 13:36:29 -0800 (PST)
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429385e9.6.1798666588933;
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm957541075e9.13.2026.12.30.13.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Date: Wed, 30 Dec 2026 16:36:22 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230163419-mutt-send-email-mst@kernel.org>
References: <20261230094131-mutt-send-email-mst@kernel.org>
 <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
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
In-Reply-To: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>

On Wed, Dec 30, 2026 at 10:09:00AM -0800, Linus Torvalds wrote:
> On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > We now correctly account the vhost kernel memory allocations to memcg,
> > which is the right thing to do, but of course there's always a
> > small risk of some misconfigured userspace somewhere breaking.
> 
> So this merge window I've been doing LLM checks of all the pull
> requests (ok, so some of them admittedly got more checking than
> others, but they all got "some" checking).
> 
> And that check actually says that this
> 
> > Tao Cui (1):
> >       vhost: account the per-device kernel allocations to memcg
> 
> is misleading or incorrect.
> 
> The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
> about vhost-net and vhost-vsock too.
> 
> Following the message-id in that commit, the original patch actually
> *did* change those other cases, but this commit only does scsi/vdpa.
> 
> I've merged this locally, but I'll hold off on pushing it out for a
> while in case you have a quick fix if it was a mistake.
> 
>                   Linus

Thanks for pointing this out, Linus.  Ugh. Somehow I dropped part of
that commit.  Question is what to do. I feel it's trivial enough to just
fix it up and re-apply, so this is what I did.

Pull v2 sent.


-- 
MST
