Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796433315;
	b=UJS4GBBKVlmGXVOR3SOVpXZFLzyxkqHmjj2FEmK20eAKR8fKZiZSTur2Xi/B6W599rIv
	 LcE20cf4YrV7xudwY5nIA0T8QXGE2LiaJnGehwAeFBitcnBwmI/orOyWd7vIqJjiwLn+p
	 qfCYQSQVBkARHRd1aE2UblanTgJCboLL5bvD09hyMCelA2xwzTg1n7cCrYkluDG2uMXqN
	 HWxdm2CZ7oxGx5TM+haO9kgZR69CmFU3J6S4J3WMykHduIN16MgnEOEJmI+qEWeh69CYv
	 kXGzN/5Zh/gLp7JCVcyMZ5ES4TZ5fOc/3eOLdzsGZIsxgfdBAtwbU7rsHIl5UvkpfAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
	b=EkrJGw4Tsj/2cBBNn4srQBUbgBI/2nMbTh3aUVLlGQ+ESnuoSKu/fS/Gtpfft5adZGqD
	 tQSqN2BJ6ZQFDE6rS5dd9jOtYxEK4GpSWDx832DUq60kHrYkdyjIhfh5fnHHqIJwdaGIY
	 L05gVgjdPJH+zBtcCK0kvSXGaoVdhS7iAVoTIra19Sd2LpPUdcFLirqo8fBSIWYO9f2kZ
	 1k6v60ih+Aa9Gi8Eqdb6+cnxpj5DXx3o0Zrd4iv8X/7Cnhv+SaN2zqmt70vSJDaA4P4bf
	 uvIKubmNSLrXqEQyX2M3I+n5sNgq6zVZxkQvh4flNUlO61uXhMR8eoiyIGO8h/VC+GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m91yBdCK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA36E606A330
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA36E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m91yBdCK
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d86f5328so11469477b3.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 17:15:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433314; cv=none;
        d=google.com; s=arc-20260327;
        b=eilBkmSUMKTjmetdYgx3iew2KrJoM/R1J3Ft8tEXWQ3BE7GtVs80L8JPoZsKtwvbIH
         Xik9gFvt2RQxyXmeUSUFaH2d3ilbjxP1EpDWlwLqzWiEWhZFzwPfvfis09BimoZF0bMt
         zeQsojSwWWjFNLE7f+swQu1d4/mLnpcEAsW5+QxtD+MaUAfeCQlqr0X7RepFbVNROq+k
         d9kq2Slt1sfhw8w4uFUN+mPt55ZposoGv/kbgt6wJ2Vxap8NCBnWQsNlwb/RunvJmGE3
         lwT3VdXO41HhaswH0UdK2qZw0KH+1YItGXisWeKIGBjwYTtzXvOdjsV5MUh9rkYNwWc+
         +kPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        fh=eJk35ivGBqg4zdeWkhjVkyrZRjWhS2L8rUr+NwSLb/Y=;
        b=Ljzl8xyg+smnhRamkEdf1Ahkv7XVIq0zOlkCi+hvSxEba098NfH8V1r3iscPbv50cv
         i8xKTQhnxCwv3Z8i5K6hy0rp0IunUZYrgupjXiob0B3HK/U6tvOAXtNy/xczRGv6QHNY
         XOe9UQHGxDqIH3ucQpyU8eGWLPS1h4M5QzWh/OW4jYSbpi6XH9r+fz+P6McKMZ/xy/jg
         PjnqCz/PlHY/wLUK7/DBhvZy2oUW4zPQkQWUX2Wul8QN0V9aiFCrxgi9PXJN0/zInDCQ
         00TWnC+hCRUlNJ7UpkU9Hj/fd8Raeb8T3F8BqgAwElfmRw5DnoZ+3fp+M1lCpEUuJrLP
         FS3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433314; x=1797038114; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        b=m91yBdCKKwAxoTyvs6UHLbObT6gO10JJwwR6RVCNCYLxoLjlMD8scS7tfNexW/Nidz
         XRi01Kh7cXe64F0jGzYbjVRXUV00dXEmI3bc+j8tM/iQSSZaa6Pb9E8dzbdCznybGgZf
         /cU8unVdeDDDLyjQ/X6snz5IhEPb65+Br24qPz8MnAf3/18+MNY0wn7usJ1FOiRdTmI3
         NU3/cq2bkgNd71zSxPeXMbySHMRZ3caPPYuXfIyKIhQvKag03kaszYzUTNVbWAgwVK0r
         KcdvlEtYSZxYnspUimqCYJ0HuXK19nxqmV0SQdZP1yuvdwVtsKUzGRA+5vQRWUogppY8
         fEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433314; x=1797038114;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        b=tMrkIChcj4l9GVyMDyL3MOnBEJNW1W1zMxwAjWKcwviHeHi9gWf+JrZAOK9bg54AFp
         McuZfm+zNJT/5tKaiVpr0sxu/QOCGu+yS1feTpWAaaPPUmjQZuZq0xoyjhjdOEniwyS7
         bC00s1+RxSp29oSyEi/ITeLERbib4MwZ4M/zRBxS4uFGDyoR5uiRQXIDQbZgxToPNnGy
         GkF/7nG+d+646zSZDnTjixNlVArG7fb7EpxCDxLiiY6DVjgMjvElGHhc7neDDjNmFEc1
         YU1eqvT/qFx5EpaVrTLXqZezXjEeYKy1PuOBXPxx/XmgQLk7ovFJgPSSU8NWIygTLk0R
         8ERg==
X-Forwarded-Encrypted: i=1; AL+hErGdb2jVj5DrI1pgSjkNWD29Mw7PQPgEAjrd93kZBxldwZz+/Y+6OainwmVHzke+YUctDzXaYP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuauHkOx+cpqnZk3t28z4VqyLOpj4XfPFbH2JB2ALvAV3xttu8
	p1bMg06ACwfDj4/FewTreIcpsCmnAXnTkqbKgmuFx1IzNOgl9bNkE6yhq0zgr0V3oUgSM90c9kG
	3Gd+QhlFrUbE1PyUj9b0geuw8/KvjWI8=
X-Gm-Gg: AZFdTZdOMQHB0DV+IOkbS2VI1kGQtZC/n5Iy8EOb5UHP+kuyBpYiL45S9YPxxjpMPnv
	7Py1yaKb7tGrftkwKtJJXZQxy1q0U1GDQ2DX0uFlHBjuy32LrBrAC9K6xR4k74gZK19xbFOLIaV
	b6GsoRQBXQlVfL0pYlL6mJQfMa04lHjWWICuFEaZ+kBLzCYlh00TQPn3usgvNBdIKVGLiI1xc6H
	/EuoJqxfefM2ndxkN7oYixiXtamn7b0oYYKGFolSFHiZYajGid0qp/tbtxkWgG+lGEptkcNagUD
	uRcm1PDDhB95gSmSkeG7KSt0JEYGMH2DsvWDPCfO3MhCVNLvsnPxqc5lt8PMUTs4Jzg8jtl/n8a
	q/QNL7ZejsLigXm8vAqK2yv2DAblZ3imPuNeii6zZwsm/6HfBlbxkrV/cAo0OVh2n79rIPno=
X-Received: by 2002:a05:690c:297:b0:8b4:f46c:cc71 with SMTP id
 00721157ae682-8b660d6c0a0mr20363117b3.33.1796433313858; Fri, 04 Dec 2026
 17:15:13 -0800 (PST)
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
In-Reply-To: <axNi4aU78yaigWx-@google.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:15:00 +0000
X-Gm-Features: Aa3M54ppRiXUuIj-pXBHITY8LVb-ZuIOesnflNuX8W8gOnCZMcY0KW1Tx1IFv44
Message-ID: <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
>
> On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > Hi Kuniyuki,
> >
> > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
>
> Hmmm ... ??
>
> I remember Christian and Lennart didn't want the filtering
> capability with BPF and rather preferred just a socket option
> for all or nothing.
>
> What has been changed then ?  Any context ?

I wasn't part of those talks, but what happened is that AI tools
figured out FUSE exists, and our security issue tracker is keeling
over :-)
So we really need to be able to install sender-side filters to stop
certain types of FDs, like FUSE ones, from being sent in the first
place...

Are you still interested in this patchset, or would you prefer if
someone else took it forward?

Thanks!
