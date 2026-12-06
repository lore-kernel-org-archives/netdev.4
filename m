Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554117;
	b=F1/nkvc0dwklmYEd0lFD0bsAm82arKWYMo2ekV13Cua3b2vVnOpN87vHDtynpjsuj0r1
	 srQmnMYAckM0s30vJRh3+pUS8C1hzfbAcua2XmRZOlQIZJFeG5R2HuYh1opL2XeLT6L/T
	 zUgeJh4/T3MQ0NKfu7/8ydkj23Ow6bU9BaOgsXI8xUdjVI56I9UgEFXW7SksE5ga3LXfb
	 tCePXaSq/gxPeNyZgapz6Op5SikHLZpqjuiqSyqnWK+ttRHTYTvjMC6hFVeFmRV2RIwZx
	 GVNJ7u2OeZhomdFJzLb/9dbyc2fKrj5+HS/zV9IGoFl+cBGtCVn4ZLY/JPEv2JFaC5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554117;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qKpy9J8FX8M06cKbjgRj+b/CT4brm0/kimIl63qSDog=;
	b=MPy5Z3vu9n8v2+W5AUurB/BIh6jcqvIauYamZwD3ETINADmeM9Civm6vbBRkCvOrQZLG
	 a9iV5Hoy+pMiHG+SPDb2rODawkk4m8XqEDn5rExg59TAgMNBj38WQ/UQHnEImzolCrmBJ
	 VJ2L14DGKIPA74gPh3HQpvfwmcuecm7CZ4ldp7umLW50p51LRbb3Ke2zdLpHAG0/+V9vE
	 rvbyTmWqXieeRtUascj9rriz9JjuhOqXiny3z2Zh3XPyhWgFJeQQg2IN4McViIySWCBzI
	 yR3+huxsil2wRhPphWKoFFVgrw0tNuoGLWgmzFMclsAamMtKyPLT/3vmrF/DNKrtU3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ubuntu.com;
	spf=pass smtp.mailfrom=fe-bounces.ubuntu.com;
	dkim=pass header.d=ubuntu.com header.i=@ubuntu.com header.a=rsa-sha256 header.s=fe-953a8a3ca9 header.b=S5vPIWma;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b="FNY/I4WP";
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D129B606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D129B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ubuntu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ubuntu.com header.i=@ubuntu.com header.a=rsa-sha256 header.s=fe-953a8a3ca9 header.b=S5vPIWma;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=FNY/I4WP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ubuntu.com;
 h=Content-Transfer-Encoding: Content-Type: Cc: To: Subject: Message-ID:
 Date: From: In-Reply-To: References: MIME-Version: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-953a8a3ca9; t=1796554111;
 bh=qKpy9J8FX8M06cKbjgRj+b/CT4brm0/kimIl63qSDog=;
 b=S5vPIWmazMdknEGyl6PTFc+rARzPNjhZsh75fUnDP1OxGJl86WSsGewd3FR2KzLNT8GS/xL+Q
 vMKZH9BoG93OP+JgY1IZeOAAYjZHo2KgAfhAH5pUOh6/fAL27WsEDHP0r2eopaQjNOUQkBLB6jz
 rvMR7AT4RiMp08dLk6XDMR6eZQ7M7KuOlkAY6krHkjkkc65PBmkzZkovcikChjIjItCNjctYvcX
 vDB/4Jpbqc4+TnMj26qOvgBsC+6LDYa83KK5SnRPgDhaV7gl7tZi5IrzYoRYFfiHMSPtC7FxO5d
 50QsG7CH4ER/KaH/V3xvYEvBEP3UfxOh3bRkUyUigqJg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: Cc: To: Subject: Message-ID:
 Date: From: In-Reply-To: References: MIME-Version: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796554111;
 bh=qKpy9J8FX8M06cKbjgRj+b/CT4brm0/kimIl63qSDog=;
 b=FNY/I4WPvhHdly67pu0O963j+2j8yKLV49Oa2Uf/cN+Y/crMyJD4+o/ofzjxzKSvtzn4d/976
 Y1iEhQ6APNcmcRM45qV3eFNtdOTzkePQBlndMMcVZWIlm8/HdAqdytHU/Jsy6H44xgCAeySmd+6
 a8+dwfIfjKvhYwr7ik8QIQI=
CFBL-Feedback-ID: 6b153d7a5e0137d5679bce87:07dc642ef6a6f0e74a05d6d2b0681771
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b153d7a5e0137d5679bce87
X-Forward-Email-Sender: rfc822; r41k0u@ubuntu.com, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.48
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57ed36fe509so1345190b6e.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:48:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1IZ1Ff8Ik9p8gHVXyiaCMudL0+PWoQugNCBS7TJrvD6VNQGNvUsdzOA/BQxZSp/zPUu1h7bQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KjhfdC4KnhWjv/mTAUqkqacKa3LdMpFvzJ/9sBbZ7Q2/z3gE7
	1FeC1H+LGN6Jm2wZoy9zjTsHrLNR4oy4Lso/hDS+u9KfmzxwK4sVqf8XmNo7jDvS6YulEwJIuEd
	WQq+hu1ujYm0GD6HpbPau81ZN/v2+wZA=
X-Received: by 2002:a05:6808:178f:b0:571:7119:5855 with SMTP id
 5614622812f47-57f208af8f3mr6488257b6e.52.1796554105442; Sun, 06 Dec 2026
 02:48:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axPUDKyHAFXUXdp_@x1c> <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
In-Reply-To: <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Date: Sun, 6 Dec 2026 16:18:14 +0530
X-Gmail-Original-Message-ID: <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>
X-Gm-Features: Aa3M54qTNg5jPwb6iRuNbEWlwUF-aQy-wk-Mud9JBRhe9fTL_MQMloTQ5GcUmO0
Message-ID: <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>
Subject: Re: bpf: tail-call targets bypass max_ctx_offset checks (OOB read,
 KASAN splats)
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, varunrmallya@gmail.com, kc@kcsrk.info, 
	ngs@cse.iitm.ac.in, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, yonghong.song@linux.dev, memxor@gmail.com, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, yes. The attached files are not patches, they are the bug
reproducers. The patches have been sent as replies to the first mail.
Lore link: https://lore.kernel.org/bpf/axPUDKyHAFXUXdp_@x1c/T/#m9d34e66b851=
bfcdc1510bd57f054b404089fd516

On Sat, Dec 5, 2026 at 11:12=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Sat Dec 5, 2026 at 9:06 AM UTC, Pragyansh Chaturvedi wrote:
> >
> > [sources attached]
>
> this is not the way to submit patches to the mailing list.
>
> pw-bot: cr
>
