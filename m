Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796567351;
	b=XKu4MeaRY1zwFhGg2QVRzQn8EaS0B9twGYpXXi889YpPgMx5eU2WRULYG9AxmsXhirgi
	 tvY4fw18+CqTxxxKTAsEAW3qDOImWESdWEmdNchhLZdFtdjZyqQBQtAE/btm4jX6J0S/g
	 g35mOLWV5iUKyV1xbWWAii0nMKFO+GENDYX8FEZLnf/ciQM/4y0iejHSUCNo84Z9Pg8EQ
	 SB74eaB2oNQk6MDcJkdJi7ESku6K/KQU3gsdukLzx6I696mWR9ybaofofzrcAd+NQ9rDU
	 TUTQbYz4Qzn7ZEkNOSsrI2cBAfr6uSRQd3MK8NYOwQqQy9bhhe1I0NNt9BmT9X1+Dig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
	b=A6i/PFwVGclH7daSVChkxiGxfW3qNKuHMolj5GR1QRSoA6+FW9Zhy1wGW0mBGyjZkNGn
	 FkBC8DWC8bkS0t4W41csDSQK4Dk3HHRR7Dbo3qwyq73l1e8nj2vRfSa3KiZCV53I2DaY/
	 00MpzZOKe1T9owHmIAUjhV15WY9aEB/nibEZ2xD9i0PErL5XIolWTRmg4WGMHFHOHVLwy
	 C/C8OP2LGA0DvqI6epXtY5eSiE4GcquG/iYuUo6fJ7atOjmMaOsvyokgeQ5pZevoRtmGQ
	 OsYYCVOYB66wIg0HzituJ4T4MAnvJBXu/EFFPaO73V0sjTira/VvMmGJQcQ5KPlvnGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BofJRfem;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D144606A324
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 14:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D144606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BofJRfem
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05b465cd1so16864845ad.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 06:29:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796567350; cv=none;
        d=google.com; s=arc-20260327;
        b=Ik+kTj47EaxOIusNql7TCsIvah9ztCgBim5DBU6FncffyMnJadAKuGAldvmW/4K15k
         2XY4NqH9xsl90PD7GtcIOpckQToNY3nJgxDMbiO1ZOoXwoMBg0BjA3tim94214PbATqd
         yzkqlVTf2dhIl8IYYn8SKvQB3YjfiX0ORaHM2fGPi8n5x8DAzcT3GDrFtxxM+8XYKWeh
         3iQx98g+788FNsuOjwKInONcbqTVtBknPx4N1AEUua5ZUKecUqREvTJpnBAqeJQ8EyOj
         At8IaIKSrl9CKTwwxXsKUbWzrkuR1mvYl4eFcVdrYR4Kewk9lMXqWiexYDpVYHAhbyPX
         HWRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        fh=sTmwJ812HJ5umgmv6NUSJGi6D3caBzVVFvkJkwJolYE=;
        b=NyVoIxBF3KYlLfgXPsfh71+mplxscoIPmJWyiZQValtGnofeMmi+JnwY4PkUhrP/kp
         vb9Z7robagzD0TiBOEgd2sSiQbRQYwdPyqWKAPcVEC1m3aky3kNPgXt7AFIkWnt6s+mT
         aTGzR0Z+d4QSZSjpUDiyaynBRJED+itDJ8m0QXrqFkm0K22t5Ulzi8sxgkPgJL6g/vcv
         AkbWL8wguiHs/YzM/tZ4pmsOgDp2YthEG2C0wmRWRyG6FED1YwE87jJJ/ZQz7qUvobDC
         gsd3HN+rOGUOqDA5ZUC+kqi+qg+WcxqYQepp4haaCsr2TnZolSsS6uv/CM/ByV2F9sZ8
         c9Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796567350; x=1797172150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        b=BofJRfem2gw50pghIORXAANQoFyYcgnwUtROmV0IFF5dn673lN9MSne8dyGdhdXAUH
         r3RTYBHnC2N0nlq34XDklJhTCOY6ub3E0ft1QWwnDWal8mCTD4Qg9F1Uo2Z22mkhZNts
         KI3RuzwXSZYbkuMhTLWXufIIdznEm8xdxb1Yj04laYxQv+Ydpxc7j+BWNUzWH9JbCqKI
         3kWKo+KHmuDpKw9PCiInYWqX2YqjcDvGm7MuYaHZCrhWFm6Np/6aHQDWyOkrnQm9uKMX
         ZtWo+P5IwadxSb8jehLEkIthLqfOtI1gNxw0GGhTIhpb81xcH0F+2NFseqZmxOES3i5o
         7fnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567350; x=1797172150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        b=a6KM3vWk5ubjZsCxPAv9F7X/AyHf+HBykcLcIBra1Mfe3gaQ+pyipDjneKfFFJMeyS
         X+Z87jOBPh0b6C/IGvcPd3D6qUzxG41j/qaZY1CLobcCelD/yu+dhN06XOtEOl0SucvX
         TuCVD749scHeKNApCDJP1lsGXITaez3f/CbAXaGp7+OIaaGwv9BtbXV8yVVJrFke+Fio
         J3s558jt2FeYQAW48P0fNw9PNrEOnQyfPhjY1+DX6Bd+98EdUN3M3SBRh5NqiAZFdi6o
         gz5aMj6c5WBylMK7O5ZqhK1GajYrfPIOdkuB8lfjIZy0+DMSkeqzSo1u64pjUPjdv+kZ
         U58A==
X-Forwarded-Encrypted: i=1; AL+hErGCYh4rfpJJZcuZKxn1mriDZ3CH1cE6oP699/D+6XCZfVbBuNMOsbE7HLlSsS2MlhSPzq5n32w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc2xB4rlk9q5R86q9Y87NmjAxY6p7qA90PRM45mKmJOMDslpUv
	Bb2+7UuM+3esUa6bfOvqd4veI8LyepKuE/40Uc22dPturikK6WBDD+jmhr3duNJHuCphumPW1N/
	pMDGPr2gJgLuKCsZCAp9KGNfmCXa7fdSUlRvJ34WK
X-Gm-Gg: AZFdTZf8U2uPwxQv5fa3OlUTvIsKAcsFG2AFDBvkSkcUn0rBXF9r3kMdJOZCfR9UzHT
	xTSbPbJZyHyJi8OFW7SeLizWRLwPK7ncrBnNur3PXqIfrIe91nLkaQthkWylSbiVyutLa7aof+U
	CYC5MTNvB3HRF9wo7o+r2LHzg/23u72LrdYXGLuWue8tTiO/9pzne9otCFACUVqeLatitjYLk8h
	ZJFWXj9y6RmwLwAE6QVw1RlbjlU/wcjPbwPdhCsziDM9yh+AGUZ6Yr7egrJpMY6/gbTMgqFJtN6
	9gYnXYfnw/dkHH8jafxem3eJbaGm7nD+5Bm3EhmyV4mEv4/XjzGbr6K4Aphr9O+vWmiaarOoxEf
	8/DSsH28ASx40C/fqcNfv8id3gfpd5nAf8IYToLie+hlV/VIKgE23WaJ+uOEpGjpJO+Gi5A==
X-Received: by 2002:a17:902:ce10:b0:2df:9556:6848 with SMTP id
 d9443c01a7336-2f1ba008766mr68037535ad.4.1796567349843; Sun, 06 Dec 2026
 06:29:09 -0800 (PST)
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
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com> <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
In-Reply-To: <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
From: Paul Moore <paul@paul-moore.com>
Date: Sun, 6 Dec 2026 09:28:57 -0500
X-Gm-Features: Aa3M54qeG4eAikzVRsXHz-1MfHY0BtZPOHIZ91KlLXtOkBgiy2JtONfcz35I5f0
Message-ID: <CAHC9VhSzO7e16yPdEVRP20ZcJ08zy9v=YJeV0L5ypT4Hf4On1w@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Christian Brauner <brauner@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	luca.boccassi@gmail.com, andrii@kernel.org, bpf@vger.kernel.org, 
	casey@schaufler-ca.com, daniel@iogearbox.net, eddyz87@gmail.com, 
	gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 6:42=E2=80=AFPM Christian Brauner <brauner@kernel.or=
g> wrote:
> On Sat, Dec 05, 2026 at 01:21:47AM +0000, Alexei Starovoitov wrote:
> > On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> =
wrote:
> > > What has been changed then ?  Any context ?
>
> What I objected to last year was that
>
> a) only having lsm support wasn't good enough. We also needed to be able
>    to turn this off completely without it.
> b) fds cannot magically disappear or the fd list cut short as this
>    messes up the order. With -EBADF in the slot, an opt-in and a flag
>    the order is fine and it's transparent.
>
> > bpf lsm can do a part of this filtering already:
> >
> >   hook                 runs in  socket types      limit
> >   -------------------  -------  ----------------  ---------------------=
---
> >   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the sk=
b
> >   file_receive         recvmsg  all               final fput() in recei=
ver
> >
> > unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> > So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> > unix_stream_sendmsg() has no such hook.
>
> We woulde us it in at a bunch of cases. Two immediate ones that we
> already tried writing:
>
> (1) System services that have to accept fds from unprivileged peers
>     but must never end up holding certain types of files. FUSE files are
>     an obvious example but there's an a lot more.
>
>     SO_PASSRIGHTS doesn't help because we need ot receive some fds.
>     Filtering in recvmsg() doesn't help either because by then the
>     receiver may hold the last reference and has to put it.
>
> (2) Request filtering. A service is sent sockets or pidfds with xattrs
>     set on them and wants to reject the ones for requests it doesn't
>     want to handle based on those xattrs (they can be read locklessly).
>
> sk_filter() is a good place:
>
> * we're in the sender's context
> * we know the receiver
> * the files haven't been queued yet
>
> The crucial part for is that a file we reject is dropped right there and
> never makes it to the receiver otherwise the receiver will be
> responsible for cleaning it up which can be abused for a targeted DOS.
>
> So file_receive() doesn't work for this. socket_sock_rcv_skb throws out
> the whole skb so it doesn't work either. We need to be able to filter
> for fds we expect and want.
>
> The receive side has most of the pieces already since we did a lot of
> work in that area in 2025. Ever since SO_RIGHTS_NOTRUNC a file that an
> LSM denies in recvmsg() keeps its slot and gets the errno instead of
> truncating the array naturally preserving the order and thus allowing
> very targeted drops while leaving the array itself alone.
>
> So what we need is:
>
> * a per-file verdict in sendmsg() for all socket types, after
>   unix_scm_to_skb() and before scm_stat_add():
>   - unix_dgram_sendmsg() next to sk_filter()
>   - unix_stream_sendmsg() and queue_oob() for the skb carrying the fds
>
> * the file needs to be dropped right in sendmsg(). It can never show up
>   in the receive queue, the inflight accounting of the gc graph
>
> * recvmsg() puts -EBADF into the dropped slots and raises a new MSG_*
>   flag so the receiver knows fds were dropped. It can't be MSG_CTRUNC as
>   that will result in an abort in userspace.
>
> * receivers without SO_RIGHTS_NOTRUNC don't expect holes, so for them a
>   drop fails sendmsg() with EPERM like SO_PASSRIGHTS does
>
> Given that last time there was opposition to the idea of letting lsms
> modify data there's no need to pursue an lsm implementation.

While removing a portion of the data passed, e.g. dropping a passed
file descriptor, isn't something we want to support in the LSM layer,
but reassigning a file descriptor to a null/dummy/EBADF/etc. file
based on a security configuration is reasonable for a LSM and
something at least two of the LSMs do today; albeit not quite as
needed/described above, but I see no reason why that couldn't be
added.

--=20
paul-moore.com
