Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466308;
	b=IvDmupCxgtxPhP4NXKtPrY72Uilc/jb/suBGZN3z+1pz8nEvmn4kvvXF+aLszrnDclsE
	 kR58dtSbE8LYS6DQGgbMy1m9uHkyk/0LjB5JMqUuPDdk85W65NewJzYmmfGcp8LYYEuEu
	 yIJ8DqgpALd77j320nENrP+eeMyBcKE1EM8ruFWBMMYOGAVVaOiuKHJX2VIOFYtoeyhtw
	 /1DSf+qlWJ5q0/F+nSVCYQ+vNGwdYZ6JVSssSFeTJefe6qp9TQ9osCKLPSU8Pabgr4qER
	 Z6daJPs5H159hmnjw0OmTMjoDfvScMEYVJwd3RqiLJ8SYzFliWYNgSVzSmmRaz5/uGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
	b=UjgI0FnEIklUiDy+pG0EwIdsSSbl3GwtTYAw0PP+OsN71sZQMw7vQUSbBnmjfuNmnNMt
	 oM/5GDI0g37e/9A/9i94uVIhnLiqT3RHjfpwdNltdPB9pCfXE2hBKOsTZhHlP3nTjxN1h
	 oMdKbw5W4qaE31OcEtDlzKF/5SSPvniFqDrGUdghda7XZmDfaY8Wj/7RwBjNsL3cNtRnB
	 iyf7DBo3IXYBGkqHF3w73zUGhz2oouUvNM4fTowyD7V9h2sMQT9TOBKBGqkNl1fXQQmPU
	 E5cGv+7wV9PyBp3xIYvbDMIG8X5tJp2wGF6ExsNnoPCxwDNGJ4EHixsqoE2q3SILwlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2tjiQWO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A66A606A333
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 10:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A66A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2tjiQWO
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d86f5328so12715427b3.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 02:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466307; cv=none;
        d=google.com; s=arc-20260327;
        b=bnFGRSFotepwbc62B+oJmLsEk0n4iWzACBSEZFOEh04wQXwwaTrpDSybqdKWAE7kcl
         +RQWA+TJcgQaOP6aGhnz6U4zfiP+2rQJzzB1v6H6CeChxW8ESliAltp+X3SMPcM2CtbO
         ARzn5fkP2FrR/CmKB2/baaM3hxm7lzh24vDAED0Jz29GLogZW4upoCcqJpgwijCTm8hz
         cSdEaLoRvbCtS1VSb9W6vNqpE/D/p+mr+SpTyUf98UtYs+evSW6xfht/vH5cr/yKpGXa
         O3eArj3zrOTYENBMgW6s/g4vewfvxOFw/vr9KBmFNQ1MADSL9XDD4QXAQTGXpYElaiSO
         a/6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        fh=oPYRS5AhfJk7luXcFSK48vciNxZjKWjzj/T5EPXMSUw=;
        b=Rlt2C0NV7r7GdK4O02ewj2cNGSQSd480AAqt0HcaN+LS8hD1IEa4uQsIkU0LfS/MHw
         u6FfeqCuU18NPbwsToIZGupLlHopVO9xClVhMeJV0e1a6Gf8DzP/Z23DY/eiGQkTnOu6
         /bTEAZitJ3MHiWVeTyFJgotmH/hkqDxOIUMbBO8+tX6qzuU+O7iVK3PQjPypNtaztCTQ
         wCxBuZHYVLUBvwddivCap23Mn81TDNF6MfCKMC+9CrqRHA5ZEDqixFNWgAh8mdAkBJ50
         eSlB9VSy2o69Q0ebtTDw3w2aMge59TfED3dYGVraZPoisGS9mt98bp8SH1CnFaP1kr4n
         8C9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466307; x=1797071107; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        b=C2tjiQWO2DokFd2lAUv/W/tcWuqZf3SdPF28aVOVlLKCRgwqXW1QHH/6nkImkR8VwJ
         QZajAxLmn9ubCOHXgOwqyOrbB/tEFhVQuE9rOZULWGP4ZZYBC4y1GyAEJyTIzJP73J1D
         jsYMkr073GVQsSdBelLzqLK8dHujuK9kfvpqHcHArU3Jve2YE41X1YVZlPZybSblOTTn
         oFOeEhSIbsn4A2fFKCSPuNU8Lt7FT47dftQd3QhpFvkmM75fz52G123ch4cRJZQyAWXb
         v+229ycgSfztQ0atxd6ipxjXNAjUyVpfLzjEoKnn0IEO2DKYzFXZa17YPP5avH1phn21
         k8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466307; x=1797071107;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        b=f86b+00UMHZmpk5/mA8apzWEkeZt9+gupa+HdZT7Vw9ExKPJJ8iXOmTP04S1yCHPmP
         vgPvhKqJ5XeKhZqAhi4RdovIo1ah0aiPtKsYjsv5mLs2U7sH+HrTw50QexMpdairpHBZ
         yo4aVC5lRQ5qhSvH2HzmWat+zzrUTkB7sx2olFQAtVh99LcqaMYO31xFfKiyqZW0RCeF
         xQ+mkz3k4CAwFreOBMcsUEylNjbfN6QvpnfzunkfNsP7djJF9z/D51PB2Yp33SA60YUA
         Niupf/cocNSSLWGD4zpm6KdT96A8EyHFBd1EVGIhuODLSvD/pcMdJiipMa1h81Tts66F
         lfpg==
X-Forwarded-Encrypted: i=1; AL+hErGDgQVl9Cb7pl6var7wmz/H0ulN2iFmdXFBYcf8E7cwy+bDdxXLcUqvkMBpzSyRGJWr8+2rSSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9GT0W8snCyIs0bnYVpSpo4cmNGgDCZ3X05sMaf+HmEQeAJ7ch
	uz3qY+ZzrtDobJF9rCtqteleF87mz2aDgt7fFrGvdJUa0Dj7ksocLzx7C57f/MmrI8RT0uDFOzr
	SgDModZrozeArZP7nv3tsinVXj0WHaeQ=
X-Gm-Gg: AZFdTZdfbmAN2J+V+hRwnyvSSlDNkG7m7oTMcYsqeml6hAOEetfsm121dGeDhcn8AT6
	3RiXIhPvw6OstvkLohJ3HKHdZ+1mp48guoxweEQCQEtyKHdo29JNyqdjmMS8P+jjYqx0AcDHyew
	UOSShgonXYyvedFucWfTfunJ6KzU5IM6oRq578m8/Rq9z4ZTr6Sx7VzhdeOCQQQInN0OutTTxwq
	a8qa85mfqrWtQMJ2pMVpOwSX4dYZqb0/rfsAyVnSKBC3nO7sf35ENs5BpAke9SJ49MCH2eH9HZv
	T8gtTSN06o+e34eVC2XrtNY7KycCFjXZGhVSNlm21LceB1EuMBAlzEsFO9eEq5JvtriQYYffod3
	qNO9OcomLtflqjq67+hqqhUFt6+vQDRYhZ6AwOQ3grBE8RNT455ISeAkg7FDEGg91l4gx68k=
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2e1 with SMTP id
 00721157ae682-8b659dc869fmr27087597b3.3.1796466306864; Sat, 05 Dec 2026
 02:25:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
 <axNoQfXHYj0K1nOl@google.com> <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>
 <20261205-hetzen-zeugnis-obsolet-2b351f2b3ecf@brauner>
In-Reply-To: <20261205-hetzen-zeugnis-obsolet-2b351f2b3ecf@brauner>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 10:24:55 +0000
X-Gm-Features: Aa3M54qiCyb7UR69X4gC7FX5PYVx3eFJ3TUxOdwsw-N_KoyJkhVcH37JYwtHB0Q
Message-ID: <CAMw=ZnQ055NOk0iiSqO+x8=h47so=dkimfZseU7eLW=4DsHG8Q@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Christian Brauner <brauner@kernel.org>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, paul@paul-moore.com, andrii@kernel.org, 
	ast@kernel.org, bpf@vger.kernel.org, casey@schaufler-ca.com, 
	daniel@iogearbox.net, eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, 
	jmorris@namei.org, john.fastabend@gmail.com, jolsa@kernel.org, 
	kpsingh@kernel.org, kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, 
	Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 10:14, Christian Brauner <brauner@kernel.org> wrote:
>
> On Sat, Dec 05, 2026 at 01:42:24AM +0000, Luca Boccassi wrote:
> > On Sat, 5 Dec 2026 at 01:29, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > >
> > > On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> > > > On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > > > >
> > > > > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > > > > Hi Kuniyuki,
> > > > > >
> > > > > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> > > > >
> > > > > Hmmm ... ??
> > > > >
> > > > > I remember Christian and Lennart didn't want the filtering
> > > > > capability with BPF and rather preferred just a socket option
> > > > > for all or nothing.
> > > > >
> > > > > What has been changed then ?  Any context ?
> > > >
> > > > I wasn't part of those talks, but what happened is that AI tools
> > > > figured out FUSE exists, and our security issue tracker is keeling
> > > > over :-)
> > > > So we really need to be able to install sender-side filters to stop
> > > > certain types of FDs, like FUSE ones, from being sent in the first
> > > > place...
> > >
> > > What's the preferred API ?
> > >
> > > e.g. the app wants to preserve fd order, etc.
> >
> > Given the typical way these protocols are constructed is that an index
> > of each FD to identify it is passed in some custom format in the
> > message buffer, which means it's unrealistic the filter could do
> > something about it, I think the sensible way would be to preserve the
> > order, and if the Nth FD is dropped, every (eventual) FD past it is
> > dropped as well, and the FD counter is updated to reflect this? The
> > in-band index is typically checked against the received FD count, so
> > this should work out of the box.
> >
> > E.g. if 4 FDs are sent, and the filter drops the 2nd, the 3rd and 4th
> > are dropped too, while the 1st one still goes through, and the message
> > has a FD count of 1.
>
> That makes the API less useful. I would also like to use it to do
> request filtering. Say someone sends me a file with a socket xattr set
> or a pidfd xattr set - both of which can be read locklessly - then I
> want to reject the file descriptors for requests I don't intend to
> handle based on that xattr (and not for security reasons per se). They
> can be in the middle of the array. So we should simply set a -EBADF
> sentinel for the fds for the files that we dropped. Then the order is
> preserved naturally. We should probably also raise a flag so that the
> receiver can see that fds were dropped and said flag shouldn't indicate
> failure.

I didn't know swapping the fd for EBADF was possible, that sounds
indeed better yes
