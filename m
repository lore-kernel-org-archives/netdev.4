Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796433968;
	b=r/BV52NJ5dqEZ5gqIpWRUl5iaeuYSAnoaU9G4oUktlkuz6LZz9zWig1ns/4/QGQPLBbd
	 0eQX8nFdFSpstLeEnCFT/RhShhTDBPZY+1VJxw2VSGLrkBe7ihgeDpFnW5E9Uv1l/LDVY
	 8sAos298Q7gLBdx/6ZFFW42ESLAT7pA5w9lSTO7k/5d9akTnyMuuaqYlEHz1AV93sg8An
	 DuRYvRpHBeei7hiiqYGXqpmJUWZDwoD52MSC6qDtAwpUEW9xS6UKZ3NETUY8UIELsHFRW
	 cAQs8vvU9nL/DNaKQMqRsksrd1vV1h3+VpOWsnbQcNDTFhowzfMrfkM32PXw5eIwx/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
	b=niqyZBQAX8bRChW+24SmITmu0ySe4M82Ygmp9+ugdg7s/0NPBkCMsxxBiYrzKt2ncNiD
	 zNj0HypyiAmOUZ8y5HINBT/03Ih8G9io6lo/wb9MV561ldfrVdtaMsVQAq1qZMGWfKegd
	 JW6TK+FA+AbzJzgbcda9ZUEvmU8e31PClu4CDQiYn2zqIfeZv5nH1cquGVKNn7hL7uqYW
	 6hXPMRGGtSXFcCPCUE3hsynyxlTOKlWmLARQ8pPXrwjYO8RM++va9RSpqEDg4EfNtnLnv
	 X4FA6gDYYRJK2H+AJXKzrt6RW+wt3cQNTqrbOxDlRok4rQjUofan697pdpaHZ+ka24g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv998TSE;
	arc=fail smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB96606A330
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB96606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv998TSE
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b30cbfa628so10305777b3.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 17:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433967; cv=none;
        d=google.com; s=arc-20260327;
        b=XkzgXkb5bQE0CvJ3r02r3TE3Z8tQrcv8DCe5HzFI6Ej7UEwxRr+yDdwr3GebdYEJZ7
         p/QQWAmgq6EF+8ZU+5EX2UqcuAjnrrGX6vbopG1vsLJ7MMOunJ6mweU9K6+b4JDEg1r0
         os4wZeytvM7ynwtz0SEQkrPaBlsgHY5bjGhZwH3L67pGGd1xyZaBNJLYPy50sM2J2GEe
         v7NObS/u+tGStu0mVUS6FuAyXbbClZSbEFKNyah6FSmENKJnnd/QQsxhr7X4+oETM1A8
         DuZ1k22glwPRSYRg8t2kA3YXGDYHTmkdCJ7PpkTdkzuQUym0g0ubyeMWctg3/lNBXTwX
         hDEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        fh=3Tuql2aLAd2qfcQb6b7B9vnIphRHuOemWRAeaac84Ko=;
        b=FBH8Ce2nafTL3HPJ/tVOE/FpfcER4jzjUCVBdQ9jkEyYhFo1hQHjEFPIoRNLPHAifJ
         H7XEtMhXqGV+jXtMouL5X6Wo6CQN1AMHFV6D1AXbHU2gkn3KuvDMC1PgKXZNplPjY8Z7
         Nzk9gPkMP8na3x6E7xzTDLEwq9B5XW7rJra29uIIVvfGySoWczRKgctUluL4GPzGEzu+
         HnqwG8j2AQWDk8hdG1/zxmQLuVjlZdQSriAdxC7+unPWFP+FXI5pmvzVl3gVVa5A6A9v
         GLwfoFUhWyJwLQuwIw7rDTzGTHGlD2xl8njIoSLdBZyQ8XdagKae4ytx1Ze9Fa7T5OVg
         Jg+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433967; x=1797038767; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        b=lv998TSEuwwG1cTAHlQcJHHziJctdJG9l5YkYTyQgypMfjS3wUqmS+ZVlFYJ6TUgr/
         IMV5DkX3iBA8J1PLLXP49hf7SYKIUDKfP8MJ8BuuE5p9AJRUnsAD9YwTP3mrB7Q2W80W
         /mO8ynGD2AABDen9aEuBOxY7TTe61kHiT9FrssVkSyzq+gXpkEibVD5JYrrC91eHITp1
         qc7PVAwOArdF7FvjIN2EXKKqDuFT612uAN1eY2P4TmmzmlKuAi94QecykJMnLjpKSgzw
         O/bgz3fFTYbqtlpHAop9VjMXqr4RrUoiYo9xysExsVRd44gCvY+7XKR4wQgytt6G4r+v
         Ds2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433967; x=1797038767;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        b=cMWfSEMaXzDotFEx+pLm2a4OPU2YnXk7NogYaMDlKeOOByzfeuYUYDiFLuf/HsdS0y
         8hxS4ltZEDEwIsJufO+i14OynV6GRSJzAV7IzaI8zDCmHprqn/mhr1wSAolJcuVtDNFu
         LkOEkaDJuxLgiLuhJSEZ9G8+NhmDg41jjc2C9+wyrUyjB/M5HO/D+ATYStbgaYVze9lq
         gca8x/I4jZszatN217vRbMp5PD89+WMWTNxwUdpJ0K+SSBjeeOTCRsOoKN6ZHKzKikcy
         MQ21MxZIdEUXFnL9O9ubX1u4NI9Knk3Im1b9zMRltdK2xRawvW0bsEW7VfB4BhNO5zKU
         OgbA==
X-Forwarded-Encrypted: i=1; AL+hErGjn5hwSUFu57B7wAEeI1+W/4L4mADqjeVODDROZzeFUt0mG/Q05Id1MMsNARPI8AdB42sLxvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF6Upv5vDyX+W/cw7Hr+24cj6qOJdRpgcInYtivmbtN7ttixhm
	dp/bdAy9zXd08WKVf5UmkR0rchf25Zk2OnQBKOER3/p9TjfuliFqpycj6APffVON9briKUFtCLP
	HPbx0dAinzsOeFlw394pDsw0aeP7sdg8=
X-Gm-Gg: AZFdTZcWMD0cRgb4/S+VyD4exTL0hDQbos1LV4JcJ4nMHGKyud995ughIto1X06gMMp
	TNvpPT4avMSrXu5tpNV2acwdqfC6f7yr7Y44Z6e6hqpKDM96AKazlzgjwmmNqSC4Rhq8YANiEO7
	mu6SXVcQjTMXeDD4V9YYmcAhQeEnrkHpz1eYhJoBn7BOsM2hfmagE2QTy2+/D/v66XfxB2Y1noW
	CIhWDKtjTeOo+vlJs5vOY6RptKgi6V0V22xxwSPfEL/wcwWtWxf34hHZQEBOLqlZ4ixTQW9nfa6
	mLZUga12wk/MYrUlnqoiHc3HGKuuEReGFSoXKeV/uvV4Nr1EXNh2yYSDrOvx9CIXn10IRBXHuVx
	tFDKNaBp6+kqibS1GoSCobSOrx+O4O7frdFqXMbnYw2vIVz6utw5rWQfZRpgd0eXr1R641o8tU6
	vBZPdxRSm1EiV1u3gg
X-Received: by 2002:a05:690c:6086:b0:8b3:416:b198 with SMTP id
 00721157ae682-8b660658599mr19459247b3.21.1796433967636; Fri, 04 Dec 2026
 17:26:07 -0800 (PST)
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
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
In-Reply-To: <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:25:54 +0000
X-Gm-Features: Aa3M54qpfyh294_2agCYt9tuOIUdNLImbZJ_fJqVGrRgEl312EzlWxLdb5GXmAU
Message-ID: <CAMw=ZnRrHzeB+woxvjV0ZkzbpGiZfxUh5GJ11wjhb7uKExBcTg@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, paul@paul-moore.com, andrii@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:21, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > What has been changed then ?  Any context ?
>
> bpf lsm can do a part of this filtering already:
>
>   hook                 runs in  socket types      limit
>   -------------------  -------  ----------------  ------------------------
>   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the skb
>   file_receive         recvmsg  all               final fput() in receiver
>
> unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> unix_stream_sendmsg() has no such hook.

Right, we need it in unix_stream_sendmsg()
