Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465262;
	b=BIyBxq++PYE0UCc8pv9UZdAWP67MHIwADG79Rz1lK3qVK/wCgjnKfq0e1WyG70AVqBrI
	 V4WYPDNCAtbGztDtMrzVyfInl4DYAHbXPOGwTjyOvOrvh9i+SxuwM3mBk8MTYagZVwys4
	 wFOegvXJsNqnuDvdNHZgiK3hWj+ytZeEMotX52H/QSGZaAVVwzepCBpEWnyINMy40yKHB
	 zqDTbi+Zp9svJ2NmDYcrbXJphe9eKy8KA2Jvo9ERTWocgkFCE51HOBb4lEwPAQ9JFZ4Lw
	 7rexmOQYpSyeWr4zeUJ4apHfQBCkB3WHeKgBW18nUbv2dyMI42ia1fhG+H1L6XO8wMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mUfd9+N+Qk4rLbfeEh4CRqAlrDT3oYb9HYu9HbFFWwY=;
	b=w1QGqXD0JHPuTea5vvvxqIXdwu79p/93kL8caZKpgYNESLwXbG4kKpkRjJgAwmZTxNjY
	 WjJZjXHoV8VHuhqkNIn6z8/k3IDucV+w+Crr6EdFUOidApw+Xj8qACqVpZMqveIk0jSuN
	 xxi8dmlNLknvnUDBkuN/r+7GpULgb4/VoICxXdL/ZWImz734XXd5bbSx3PKrjhw1ukNzS
	 VUmS1L51o6VE567yFUiOswedsPKlP+cWXxoMvLxzvS2l2Y17KkSH/youoS6CU6dvAFs2c
	 Vbg6VRvGeWWCATv7gXsN4NiGECjKvetLRVJvy2UXaMWQjbbMD4DenemI6QlX+C8Vg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p82xZzjY;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12D8606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12D8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p82xZzjY
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536778a8137so3968571cf.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797465261; x=1798070061; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUfd9+N+Qk4rLbfeEh4CRqAlrDT3oYb9HYu9HbFFWwY=;
        b=p82xZzjYRAj6tKQRLml/VVgsolioExiA+oo0pZNlwMsepO5nncLlXENDZ+fmB1LDrI
         kpN446LYNaoKcvyidJ/2AY281F3wDss9b+Hz/c25dgYrnr1y8S4DkILuwrS48AXufVrt
         eq+hsOJr618mPppAhLdT0Te9HJgYcyQTDuL1CFI8/HtgT2BLEJtHM3xVIjX3h/Zb/A4x
         zZeEq4vUMOIZ3SLqo4+/Nbsr9/I9INMcDcdQlpeaTmpbOZ3W+0S558cBiPX3IKeAZ1M5
         rluVFfpqu2zmcPFI8s/xS73dwM3jQgsplC/9OdaIXNMQi45ruJJF/JoW4u0St72N8AXK
         0vYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465261; x=1798070061;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mUfd9+N+Qk4rLbfeEh4CRqAlrDT3oYb9HYu9HbFFWwY=;
        b=Fgiv+c5rtCu24iuFIm0nHGufQ7XdKcJZ3nKwhMWtvsdLzkmcc3QueRw2Q6xu4EPc5/
         3fEJh5HgZjUn978tKZY2RpfOYZJ2igPMhfY+w0HQDH/xcIBqlbWcXmGQgnMFRHlz2u+h
         DAwuqP+EKZSFe/MyXcJDOAwS1dHrbMUYA1o9bom2CaaXB2czPRJ+il5RU72Hy9Cy7Qbr
         syO7aJrPnG4oh1cD9sWOXtYLv++QbDzNmLIgEXRKB+L2lzyVnY3wNji5coYGcAtkw0Nq
         NZgcKvaH/ZDENMJDC9e94IMiT1EQSvWKz4bW53J089lWGKJiaimVAEWCDp5JwlVatQOr
         ow0w==
X-Forwarded-Encrypted: i=1; AL+hErFWyPQw1WOI4GTtUDtP7Dy/IGlF+gtmu+3T4ago1Dsm1QMXqrP92yIWd7wgKvc+GAajvpxx9G0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9cnotRbRQcgb3vCp4i+rgh/vggp1gzH6vBkHKEx993UTLx8d6
	lcSvq0Cqiu+5hGvU8jok84b2GMfDxoDXBrmKrp566CfrihBWacQXdytmWDSfNDOoPlS7/HlRROh
	4bDpQ22u8Hw==
X-Received: from qtbr22-n2.prod.google.com ([2002:a05:622a:e456:20b0:55e:ac48:19b1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:e9ce:20b0:560:2009:6b1d
 with SMTP id d75a77b69052e-5603ffb4bd4mr49819211cf.62.1797465260451; Wed, 16
 Dec 2026 15:54:20 -0800 (PST)
Date: Wed, 16 Dec 2026 18:54:19 -0500
In-Reply-To: <20261216075109.3546801-1-poros@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207120849.1074905-1-poros@redhat.com> <willemb.22ba7af449c65@google.com>
 <20261215095452.3030986-5-poros@redhat.com> <willemb.29c24fa1ebc7f@google.com>
 <20261216075109.3546801-1-poros@redhat.com>
Message-ID: <willemb.2d67bfc82993b@google.com>
Subject: Re: [PATCH net-next v7 00/14] dpll: add a simulated DPLL device driver
From: Willem de Bruijn <willemb@google.com>
To: Petr Oros <poros@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jani Nikula <jani.nikula@intel.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>, 
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, Jiri Pirko <jiri@resnulli.us>, 
	Ivan Vecera <ivecera@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Petr Oros wrote:
> On Tue, 15 Dec 2026 20:32:58 -0500, Willem de Bruijn wrote:
> > The only concern with this is that until now this requires two hardware
> > devices, while this series opens it up to pure software. And with that
> > no doubt to syzkaller reports.
> 
> Agreed, that is the part that changes. With this series alone it still
> takes one hardware device. Two dpllsim instances cannot share a clock
> id, the second live write fails with EEXIST, and every other DPLL
> driver in the tree needs its hardware. It turns into pure software with
> the netdevsim support of the follow-up series, which is the combination
> I ran.
> 
> > I'm not opposed to a small follow-up to avoid a full respin just for this.
> > WDYT?
> 
> A follow-up works for me, thank you. I will send the "depends on m"
> line for dpllsim as soon as the series is in, so that it is there
> before the netdevsim patches.

Sounds great.
