Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432857;
	b=mTX07pyfT9f1jv4Rd/fyGYXExjnGNUBa8rlq1JIM9tCuH+uFBfOZafdF2F2XbjVVVcIt
	 xSshx2Nx6dSa4+scTqhrtMPoWJLOCTtQlREnqdeIzp9olC65UcQEtJ+YHktERrSADNXM8
	 2IzcPfFBUqvtDtsUevWXc/Y2Z1cUONvK4nle2H1DEl+uqaUbORipOcJypjsMBJa2WIym7
	 4xBI/a2/NltFIkDiJLCD/zjVfVVmCCUGm6Hd9vIBOhbGfHA80Epm18pNjo6lj0/ggCVd9
	 aLpZuEpFFj16fYzlr5+qmsG468OM7C6SGDftRf3DM1+TorSyw733fgbWF8FSUPfFOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
	b=ajzar5SlrTZEQLI2MhXpbY0oKFHGg9uVQI1Pdm/iRqYR9iVSUI5D/jt4gXqv4ko3D1XK
	 C/i5P7F5exHG0IpB7MmU7hh2qSudxcg5g+I5lp0ACK2wQDIJj59F6AZF/MLnDcy46l+A3
	 JlIJFb3NdtvRwdwDt3ghuTfZDB9TEzxvsFrpKSbRv/zqzj+7YLsqjtZ/db2vXVsz1iLWn
	 T5QZUanw2IlDlW54dGURF4eI1FJFj5noV8EIMQXXc1dA86sTRm6aR7fXAuYkmGbFbh0Hy
	 zPMSRjVbOSWvCxJNa+IUOi1Hy9zt7N5nv5iVI0zY5sY4dQmYKIMOI80NjSVZ0mPcSXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kadhPEnF;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C532606A32C
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C532606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kadhPEnF
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso1462130a91.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 17:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796432856; x=1797037656; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
        b=kadhPEnFHb4Vq8iuk4ft2eS9aZ7q7tAvuot+Fv+pprmhDAuTW7wN5NTxlVrjwJmPV/
         1IX+o8rVWphFCzhMlOlSRCTNf8m98LYr7GhuWdnZYl0emBhm/zJK6daCyPcm5Ia3eQqQ
         vxjSiAMPBLjnHWD6t5Mv9YJW8fikiP9pVDGi2qPvYKwzW1cztiygGj3Y8uuZpNg5JXfe
         rvKu6atZJI5FP2IVZKpVS0pQxX1L6rL/DhYGvdHMugEWTYAOplVpB+RfGwJxuUVu4zao
         biJw28XtI2d7sX6NBX1OZXvIM2U5Mbhgg3X3ETLjG37zSn39ZGIzVop6xFxT3btKoc2Y
         knPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432856; x=1797037656;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
        b=h+IRbNS8j5a0ERhBenRSe94f88a92f+/LmYwUWQcdqzo52IXQaXTh5s8szOnS8ukcc
         waQyUZCsRZ9Ts1DStk3xnVBIRqFck5GXp3yzOLrVpJUWt2fbOsJeGOOU7kaU7fPnHg1V
         l3bYzzYoEDs1iTMmBj2YAg8ZKal+vqaYIS+eYQeXidLJRVvPp03k1E0yIk+/uuc8tDD3
         3yKyW5GxsbQTEOU4gza10lr1rjhUZ6xqkUCJLeO127XBOBKioBKpjrOjhm0GWfcBMDe+
         WK92e0F6rT0erId+SKzrsFhpGm5icye0b17ACU2Az+DdtM5UangSOv49QSHeekQc7YVJ
         qElQ==
X-Forwarded-Encrypted: i=1; AL+hErEpKFtV9JNIIMrsjpOHa0GznTvoMjHJjNU1dFi9j91ewHPYodGm5jm1/sblDiApvGRsZ+St/yE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1tij4v0k6dHQfY8xoHAe1YUCgr84wzeoVWcjCVflEHSnq6rFW
	UugyNsVmdmNXoeQJ0/OtAF1xfFkr4NZyN6OwJ6FKb/jXOCfDUXY1eO1hCWgEwpbwcUQXJBo8OYE
	Sfpa81Q==
X-Received: from pjbcp19.prod.google.com ([2002:a17:90a:fb93:b0:3b1:81f8:3b10])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:45:b0:3ae:6fda:78b1
 with SMTP id 98e67ed59e1d1-3b5e0698daemr2918303a91.43.1796432856122; Fri, 04
 Dec 2026 17:07:36 -0800 (PST)
Date: Sat, 5 Dec 2026 10:07:35 +0900
In-Reply-To: <20261204163412.988198-1-luca.boccassi@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com>
Message-ID: <axNi4aU78yaigWx-@google.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: luca.boccassi@gmail.com
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> Hi Kuniyuki,
> 
> Is there any update on this series? It turns out it's something we really, really need in systemd as well...

Hmmm ... ??

I remember Christian and Lennart didn't want the filtering
capability with BPF and rather preferred just a socket option
for all or nothing.

What has been changed then ?  Any context ?
