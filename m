Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651667;
	b=ZSZ0rr5fJFrHdV3mK1dWmM8pQHr+Ym/v+xwJedLFMEgM2ukSuiVyCCWpx4mScqk2Z774
	 Eqlkml8nTMZWvGPIbbhtXVwQSSFVFrSqg+V/we8BbRGE2n0l/lpNq3LE2XVS2Sahwo92c
	 LXbQgWj55sUDKSfNyrEUX/OszRk4pbsKc6K9hLTc4ssjN7ltZ0F0uhM+RLC8COl8LQ2z/
	 9s0frJNHt/J4nSeC6HPrS1UGe80yIHEv76s3Qr29xWU0xOypusf/PIZg/I+DG1a2g/QlZ
	 g2xmRH6Kshfv4Ycwh7HrLUWV0qZg3551c9sl+oI+C/cBLg6hnh+9xGn+k+WDc26axGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
	b=TTCwWo2IoOPBzq5QDEeyu5xWUQq/M2qZ3rtW7o3rIs2BaFtGLg4lYXfGbE8cGngIPfEM
	 u5wAs0fZlKDN59JXpdVJMrGBczkpLELTaqlubybipNJgXVupPfzwncnt5+eytMclhY7yr
	 tzZjV6Z9B2OjadfY3Zf09yOqxIZQ1znMxkm0wPxEeoIlIZ2/+H3xVYnVstSaiv7JHLN3i
	 78+nQSLHE2TdLZS+Q2C5ouaAkaBc3h21cqxOc/On1l0uLrfX0VdS8jg0BvNR52vCKjOH8
	 AWFkhUeStLuzCYUMgLkBwOYMkApGrs6OG60q+uQB6FSmPDfEFzfZ8ooyM//PENCvNxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Hvx3NA;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2263606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2263606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Hvx3NA
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso4848617b3a.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651666; x=1799256466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
        b=Y8Hvx3NAgb++be91UDdahV/dovzlRcZoR2w+5MTE//AXU4q5EScDv6sh+3IKaDsq9M
         uiWJO+cEHw9NlGAZXDrLOndGLwwf3RMlH6yktpHXD0SLJ2kV9Ez+BxVYEHoDWfqJXGOa
         JuqJjzFkcUm5GmNNK23w3uYCm3M8q33m8jMgkYLf6sSy0dYecm8MaWRTZIrp62KGPXjq
         tThObFtRZyQfT+e+9t9GV8Kh0jvy2YHXZGVHoyejRfc3B/F3mFN1uC7CctfURYYD2TFZ
         ozMBjQ6wmIYYfrhjmgrjM2Wo7brKysp0qI//uxVAt324zTcO8kcPFE/8OGiPqIv9wM3j
         5ULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651666; x=1799256466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
        b=SpYHtAUs3JxC3Y5NhaeOKYE9GRuPfPf0orUN0TIpIWzJ/F5m8SxdzzQfy9ICVOkG8G
         EmeGQQndvlciUKPNtLMNIAXzLP6qx/1qo8Bdihkxy8/2vlJf6Un2EKIBtEB5kxezhFrf
         HpPmun1KU3x72RgvfjrRQD2rEx96nfDxO3k2sfQ7C4tb+S5ADftRxu/lOdV2/QaurAqR
         mBq9BtWm74+dczaLdVnkfqtJGGpNJYFos2vuRWmQFOE9z/To++IvLtZIKfldXAZOVHGt
         JTR1DoCkuaZPuWaxWF7uzycG3ou+rWbBMguvR9uSWfyBkBYhr/yTYFFsgYAqzpejg+su
         4joA==
X-Forwarded-Encrypted: i=1; AL+hErHVf1MvU6idpV67f4AOctAfwdLXAv+Mx/RBl7lNycMfY7pE7gHKOJGLFHQAlWvoI5GoBVF2ngs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgkh+naY+XX6s8vGZrap408xlAVOuHQO2VOZP6DXR/x3SbndiI
	EcsCmTC8nqTDzxFuDv6wzXBlK0xglZIOjvJKmSA9Bi26TVSXqg/Eo127
X-Gm-Gg: AZFdTZfNZCDvHPu1qPdMY/BWW0glYyJTg0b03L5TZmqGvosRV1/0TMVvbWcIuw0padh
	2oC3XpHuZrk4H2JPzO4Ehb9NMtXOZ/XLohUR8PnehQg4fxLwsKPc7HzUaGTDrUlqEkPKfad113F
	wJZgji1mSCSRfRdaESfXI1P7nHYrgRbwkWy0DMF6EcaWThAka1m18l5HKz3MCedslJz9+ldCLA5
	mBfW10ySVs/zXe7aUE7Bv33BIiI6FWpkpzSKMQnluDg1Np3S+rDdTfpsnIXm7rZw9Xe/Enpmot+
	gas2Rmr7h4s66jLFfRsnSrtzDVpBs/fFCKk0TgSvsEii1d2gxMs659rXtDbjmk/94ac/TkK91Mu
	ogwBHchwiMMQgE+eJ6av61t8yuRFgBF+2zFloLtqWGUXBfEKMxomMBYttyFIcWfYaTfteviu7oU
	Sq2RAVP9SVD5m0qKh/qU4kePuTj49TEATFdW+73Lf+4uZV0EhLGGN7+KE1FFs4Daf/DsP0V+Fw1
	tYIKhA05ghCX8dQSy/UFMnpukIMlBNXdTea77UGVvZe0Mejqe/x9gweaOWYubF5GO+FVqET7kP9
	cUQygfzThVUwlp8HVshwZ9AuJa2lARlKqq6qrEybzJvM5iQ6tPshlEGQg2OVV/QsTmwMGCjPYw=
	=
X-Received: by 2002:a05:6a00:2e15:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8f274e26772mr21632774b3a.51.1798651665892;
        Wed, 30 Dec 2026 09:27:45 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0f5csm23784993b3a.57.2026.12.30.09.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:27:45 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: Re: [PATCH net 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Wed, 30 Dec 2026 17:27:38 +0000
Message-ID: <20261230172738.26542-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179864434605.2435140.6438205901320207074@kernel.org>
References: <20261227172253.4105668-1-w453y.me@gmail.com> <20261227172253.4105668-2-w453y.me@gmail.com> <179864434605.2435140.6438205901320207074@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 30 Dec 2026 15:25:46 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can SEND_SHUTDOWN be set here on a socket that is still open and usable?

Right, it can on a one-to-many socket which is not listening: shutdown()
returns ENOTCONN, but sets the flag. v2 only checks it on TCP-style
sockets, and has a test for this case, which fails with v1.

> [Severity: Medium]
> What happens in SHUTDOWN_RECEIVED if the GFP_ATOMIC allocation in
> sctp_make_shutdown() fails here?

The association stays in SHUTDOWN_RECEIVED, where it went back to
ESTABLISHED before. It's not worse, so I left it as it is.

> This is a pre-existing issue

I'll look at these two separately, after this one.

The comments on the selftest are fixed in v2.

pw-bot: cr
