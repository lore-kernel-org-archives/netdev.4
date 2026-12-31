Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751762;
	b=KL6kYzyoZvPW9oJI7YJR3p7CzTCQwyENMgQ+R0btBXoDmy0XwzNjqWVs+7lHwvNp44OV
	 OGgRAV+JywpdTBaAsKRmXrfmLLDOVbWjR1b7uQe4pQNCszMg7pIPbE1T3VBQoM1o7J+G6
	 L82gzX62B+HdSoqQB7ni2F5ZbWUt87ZTOYtokjgDKvUbBp8VMefANgaHSI504MQFznGfo
	 +1Dhk8nn4r6T2HMYA88kL4Xuy57yk6UbVPSqIjuetrBZD70ugvwHQE5kHzLH6hcdIikAE
	 CcdwnvPlismcdR1NFAFX9sBwPLAHM4r/zEf8A/hJgbI7/ZelqBSh6dGbn4a+kimjdwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AgIK8pr+gBRoR200AqLp+fN2o2HrZRYWuUR6vIMxPxM=;
	b=uNuAWin9E74ix7e8MgBoj6QQZ9vRc/mn82jBPYXVtPK0rixW/oYTVg1gc5C9k3fLIq0v
	 vNNkc8LIX5xh+xIszegsjy8fn/gWAE0drqYjkF3DYon+Bg6A27WawgTlA8C68589JcTX3
	 MVkLmMMCErhsL2RQd6IAfanon6tUO1U7vOBv02UTCJCApYJyUzJbREFg3RehdxTwZ7GOL
	 yQpCZTEBmdzxHUTk8rMAB5w5AZxyfzCn4VKKL9hz1T2d2zFIdf0C1+rpwlqex5IVa0Qwr
	 5GZhqeOb3prv0NefNoc2L3GMdeURV233YmM8JZvIHFPqZeqs13IHGYSdD4naipNh2Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EshUT3Bd;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36E1606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36E1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EshUT3Bd
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9545d18b186so113391585a.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798751761; x=1799356561; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AgIK8pr+gBRoR200AqLp+fN2o2HrZRYWuUR6vIMxPxM=;
        b=EshUT3BdzLKtrqqEvwbLAZVnsENb297M69KONeg/VXdSpmYTUlU334678aAbA50OlU
         /6xlHC++MDPff2M1wfW0Qxr+TDnJNN1g4H2fz4u/e+7MAmSZseolzTfJmMK6cM5aptsC
         l2243j4ziA1sU2kkxHoAgKjDUl/KOMiAE39ogd2k0vqnP9ac81zQGc5MeQP6y14m7Sfj
         BcF2E/kcznRDLsWDrYED/PXYAt9suDaea4X6ljEWvaOGg24XryRAoe77icHxjKwMHJen
         lPlOZrhqHU3YkniC21byCWhz/K3IK85iaAinhTMbsJQI6BOl/QkMV1uh8TXhDyav3rhA
         iTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751761; x=1799356561;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AgIK8pr+gBRoR200AqLp+fN2o2HrZRYWuUR6vIMxPxM=;
        b=wvWQJPj8vmw+rbPzHy46JPlAEfwFRvWXQtFkLhT+g3TDqzI6mMhNGpQncEboDzkaxd
         /kFoagydcqrwEMfByAuqjkfuulDvFbTLYXZ0QJpV2p5ovJhVHiA2oxq56fFOmFH4c70F
         90SIK8ThQH4/n07jiD+AUcq/iXfSzNS5eU7mJLQfbRHaPZOyGhZdVKSNd9iLN3XW4Own
         QxOyaDIdQ9J77LA9U6hGIy1LUsl8J4vSpzCgnF4UXXNBD4FEr6QpjIjFC2M98mD8DVEd
         rYQ5akR15/9E8bH8NbwmYqvdT9YCJdR6G6NgmshvdtAtOUY5GpzTQg/u2kWUQsjhrI6h
         QGxw==
X-Forwarded-Encrypted: i=1; AL+hErHs4j8llwDYzKUT4VmBDyUpT4nCuQVc+JHo2x2xxx+k/6Sv7lWfOUse5qdL8r6acUHAgphSKbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDnbeARQLo6WACjFtDlDsrD3u61tqO8D8WMTQnvEWjCCgup5SR
	tDYSs6vM0TlAik63WtOlPLajVQWFtbmyeeY8Em/Ocxg+90Lqll8QjLWYbbZHVgOZT8RJIeinGQH
	bWm6Qzcyt1A==
X-Received: from qkpm19.prod.google.com ([2002:a05:620a:2913:b0:94a:d393:3d21])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3c17:b0:94c:9f1a:ccbf
 with SMTP id af79cd13be357-9562ad9106emr3808921885a.34.1798751760493; Thu, 31
 Dec 2026 13:16:00 -0800 (PST)
Date: Thu, 31 Dec 2026 16:15:59 -0500
In-Reply-To: <20261224-kbug-l2877-v3-1-6d078ed478bc@illinois.edu>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224-kbug-l2877-v3-1-6d078ed478bc@illinois.edu>
Message-ID: <willemb.35a525d86a040@google.com>
Subject: Re: [PATCH net v3] r8152: Initialize the read buffer in generic_ocp_read()
From: Willem de Bruijn <willemb@google.com>
To: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org, 
	netdev@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
Content-Type: text/plain; charset="utf-8"

Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> generic_ocp_read() returns without writing the caller's buffer when the
> device is inaccessible, and get_registers() accepts a short transfer.
> Most callers ignore the result, so stack or heap contents can reach user
> space, for example via ethtool -S.
> 
> Zero the buffer before reading, and fail a short transfer with
> -EREMOTEIO so that it gets the existing 0xff fill.
> 
> Found by a static analysis tool.
> 
> Fixes: ac718b69301c ("net/usb: new driver for RTL8152")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> Changes in v3:
> - Go back to kmalloc() and fail a short transfer with -EREMOTEIO, so
>   that it gets the 0xff fill (Vadim Fedorenko, Sashiko).
> - v1: https://lore.kernel.org/all/20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu/
> - v2: https://lore.kernel.org/all/20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu/

Please rebut Sashiko medium and higher findings or address them in a next version.

pw-bot: cr
