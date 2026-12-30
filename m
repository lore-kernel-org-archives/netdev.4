Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644328;
	b=L3t6DtIgHzMzx2imH5RNfttUyjMOpI+m+XITbv0VTIe+PREi1rSqazcNCvsLVp3aQFrI
	 DRldiE0H6B/x5i0tavQxWmiMFSr+by4HOOwIjgTAdQm6uA0eSc0NPdhRTHTWz9R3Ivrqz
	 HCCaVmwqbji8CCztoDGAQaXFu5k/QKuOAe9TwOBW9n0B/zj+tLCMdA33obgvsChDPa9w6
	 m8FQQnZKnd9dQCgWYYgd3EjcLG2YoYu2sQjOpbXjDe2KFWsLCwwr884XUa7Dc6giIxZN3
	 s9QEgd/UyM1ENvhfKxoP4yhXfh7Sra8pSbb6gZnFPP4xxbfb6zrDEeesZ1HD8rbAlnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=e3lQEOjFX02ceeMGWusbnGsupRk8OhCpwg1OTuEXV1w=;
	b=4nIlSpqwRacTPCEbPLU5+7H5bhdWspQY//cRj82jwhDMcPVkVbRs/00AsqU1JKFzlBCb
	 c6AsvHPX8J14Ejgfzwaaus5KBwdsl45Pr7+MsmxvoluaqeSCSpxT7ZG8b1JmjHMrzQSpm
	 fuqbvBaJNPMqbentauZxtu2Pwp4MwfP8Xb0qypXnsUYEJpWzncfDi5QXeypqvWUnBrr3N
	 9n6VM53Gu2wcGxUSS9g9T05LmVgN+GZsMl2/AmfudydjKMp+3dFLpNaYFsgJol6BSfdC5
	 JZgdjKV3HzsH5aqYNx2wdY0nVJU53+aYyAK1YZVIsekKniU+Lc8rXwp4godUOxEbTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PZVhYkHS;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8F8606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8F8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PZVhYkHS
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9249fad1d57so130147216d6.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798644327; x=1799249127; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3lQEOjFX02ceeMGWusbnGsupRk8OhCpwg1OTuEXV1w=;
        b=PZVhYkHScezw10KfEWW8Seo1dteXg2+OLh16L9od2KY6e14jtYOJcmJfR5YEPTvgHj
         4+QkXyeP6FfmkeAW+VR6VpCno6PoPy1ShfQPjtdwG4akCOZWczkJxyUVDCtATdep8Q6i
         gDbWyNF00rwbm+HfXrxgL/lXJFM3xnGfgOGLlJuFsXRzC0WZVvCmTi8ALlHXbI6as5Y8
         oNHXj9a6UZO4Ot12FXlvDIAtU2n0qpm9O5my5qrTmG+Lu2elgDOu2DsJTFbNKnbe7mQ8
         8CYDrxjd+9ncAsUHwN/pD+MKKXleZi8nmaT9KE9q302secZAGjHuYqu2vohmar/hDWT1
         sR0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644327; x=1799249127;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3lQEOjFX02ceeMGWusbnGsupRk8OhCpwg1OTuEXV1w=;
        b=RLaNYsrb/q5ZuJAp3BTl5EdoDH5UJYcEcvN2O8JrGDDQdFZZnRtUxxxFmfcUrcIb02
         4S3+U1w+BU3AXfhJkZC8y/VVU+ajbUBhZhKnScjaxAMckM++ThaHaq69GLKi/1MmCJ2p
         tVZ2MrF3YtbMZ8v8SM5L2WVVa7Au6Rdu9nNvmFCgT77DE0wR/TcFTx/xMrfyXToBDyip
         3T/W7tYZB5W/CDQgazqGmyg8UHczX2JYe7etfXpedUFznSANmo4xCnVKIfc43Kx1cXmz
         /sP06jQ1wIYtTA9rgWXLIW3cICZJ7u4uW+wojUoq4g0CKJ9zGjAiY8jAHgoPJeD0bExo
         EsCQ==
X-Forwarded-Encrypted: i=1; AL+hErGVaGtHKP7+HKkF8Hti06wq70oHr1an5KhZvhQWhNZkzyWk81SckrzZDJdxwVXbyuMJHXisC2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyjbUpZmAtogekJgonmhHFV4mOFXT/WY/EbzBDZ+KY50ozBneP
	N14UeDyeAj9XaEw1S/o+NfCRUnyw8kW18Z79LosF1vXwvKgij4jttgglu83YeRSrABDJgKJ9HVl
	JRCXC9/yGQw==
X-Received: from qvar17-n2.prod.google.com ([2002:a0c:f151:0:20b0:923:d2aa:6b3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4485:b0:924:3d1d:7da0
 with SMTP id 6a1803df08f44-9249fe40d74mr450102396d6.28.1798644326437; Wed, 30
 Dec 2026 07:25:26 -0800 (PST)
Date: Wed, 30 Dec 2026 10:25:25 -0500
In-Reply-To: <20261221180749.3849350-1-zhenwenliang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221180749.3849350-1-zhenwenliang@google.com>
Message-ID: <willemb.2ffe834fe93cc@google.com>
Subject: Re: [PATCH net] sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
From: Willem de Bruijn <willemb@google.com>
To: Zhenwen Liang <zhenwenliang@google.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Warren Briggs <wbriggs@cellusys.com>
Content-Type: text/plain; charset="utf-8"

Zhenwen Liang wrote:
> sctp_assoc_update() copies peer.auth_capable from the restarting peer
> before anything that can fail, but sets up the association key last.
> If sctp_auth_asoc_init_active_key() then fails, the association claims
> AUTH without an shkey, and the ABORT that sctp_sf_do_assoc_update()
> sends for the failure calls sctp_auth_shkey_hold(NULL) in softirq.
> 
> Set auth_capable only together with the key and clear it on failure.
> 
> Reproduced on next-20261210: a peer restart with AUTH (ABORT in its
> chunk list) and failslab on the key allocation give a NULL dereference
> and panic on the first attempt. With this patch and KASAN, three
> injected failures, the teardown and a new association are clean.
> 
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
> 
> Fixes: 5ee8aa689780 ("sctp: handle errors when updating asoc")
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

Please respond to or revise based on the Sashiko findings.

pw-bot: cr
