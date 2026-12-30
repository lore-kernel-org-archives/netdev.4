Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637413;
	b=jUNWUzSwIJISwjnC63wrD9Qr1QydXT1+NOBuMEjNDogURPaH4xziytILfYIZigsuz2rF
	 xnx/ylYkYW278srNMvTfHcm1pV/95K8+iJL6JceXK8GtqM0KYhon9obEfNB0zFmP4nQn9
	 tIeDWbB3WRRt0uRHarabvTIUQLb4MZZtgRjpj0iqpthHLDn9u41jp2heN+NbpvB2ESfEO
	 owfakw2toyOfMuF7CUYWTba4uCRqBDbfnMPmngYBi6M7L4UYlfNpf76RdQXltxPQkB1oU
	 Rc8MO44nSMTT7cHuwLVzXggDpX7LmKBtAAdqboCsPbdraRdjYoNOqWBNDnn7uor2enw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=1lLhYAQkOLUy3Q1nsF1WpS2kloHsYojKIzA3a4pDc04=;
	b=UHK6LroFqZidSWZqV/lt9e41WfD4WkYFI7w8hipzeBb6XVdgt+/RnhT0EjG2njbBbURo
	 H3Ip847WgzPwvLgHyRvqjQy/VwHLF22n9bPUqfoe9dDrKz8snb4jxa5//DcUwQm7XI+nU
	 dsw21SlhKx2FBqxn4H/L3YVMTxNgcftQjnKI+TeoVFQl6F72GhvWQyXot+6YjCbqbcfdw
	 QjVtJpRJn7YNC+CuRvMF9H8nNnoTTgKFEVhghdzBKYjDA0PIfMsTG9sgdhUhyKG1i9yyu
	 OQNpXisdv8rXZKRM5VrASkzYencx+avx7Bi/h/sEcNp4R6R1g1e1mrBZKR1hlq7BtpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b3GYtFch;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA6F606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA6F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b3GYtFch
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1ded16011so3738819a12.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798637413; x=1799242213; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1lLhYAQkOLUy3Q1nsF1WpS2kloHsYojKIzA3a4pDc04=;
        b=b3GYtFch2+UeU0HIHn7PR7/vbea+7PuOu8QuJ2r9s0Am29mtx3gcCt2x8hdJ3Z+CgM
         AI02B803TlMSisVCQ6e/1WIG7FzHhH3l8VZNNxLrnhUNnZN+BYJFZMAgWSSib64UXWRL
         +j07XGX224YXZh91zQ7BiiDh4vFA9l33BHFqdFdbm15qJ8od5XYi5T6BWDjrzZRy1b/Q
         pimF32Z8MqEPlJu1h1ZsCbmAMz/buqMPXKTNagyK0PbpcU1QOHg23YhdzhEa1nV4z/xu
         zesfChKkh3Oaigxhxh04an5GO7ZYVnPxXqP5y9vxUL7vVOxDxAzxzrn2VygyyqIt2LPY
         UecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637413; x=1799242213;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1lLhYAQkOLUy3Q1nsF1WpS2kloHsYojKIzA3a4pDc04=;
        b=2o7jZ5S+k3D23WKX7JX6NsxB0rkr87UAgJgbe03C9atA6ycQFhBYYYuYJvp+wsh0Zb
         e86txaVesZDEuBxWiBMwpSFnc0L7tou8HYufKJkUFDMlrj8+pn7p8a25F18DbTSwXNWN
         ZFw24XqXNVpv7gGbAJ1N3SxlHs5fSdnFHo5dBd7E1jgbc6VPjASLFmWYfP+YVZHHwNpr
         tNczTlqczQPnjRmDsLuohB0mHmzykzmerdhrooPLW+jNi+HLt/DzJpVDhBIsxQx9QAuj
         vWE85UeUOITb8u6ZIK4ABT87XCFB95gXr0heQUWBmcJsKA+3TmntzPph/lAEEfL7GcAD
         sHKg==
X-Forwarded-Encrypted: i=1; AL+hErFmLjngtxbqxUzRTgHs8rkg02zvwD+Zi+U+LBjTENv94szVqVsikTmWmZB4mIUAXNvI8QVxh5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUBVph1hejoc6DKEyvXjq0SZ/xrPiYyv4vtXYJBNFOr+cAiZQN
	5KKIS0n8uUCGpoxPMbNGnqHHxyJ46pv4qSCY0e6fPg/7q9cRzazVRw+5NjsQrSvEjEA=
X-Gm-Gg: AZFdTZdahmbJp7lg4VsIVOYYIxbYmcXqEBmEhA4sPD5okciWrpsBKEJiPxBHPoZq7rr
	+NiXVyS6Qks+OcfqTFA2+OH8rGL3UG4pAsQpTRmRefdM3fckS5PcPG/h9PGU9c0d0Jf2nqIolF1
	Fx9wtkEUzlruclp+Y2SOWNWNRo4BawIDm29NdpCpwnuJj9XXt+rqhg12rbG3NRhTh2FhenwRas+
	DoON4EQygRJsydQ9WWZllGn6StF0Gxqh1bCV3clLBEKVFS+Zgo03OdGXF4KUEgK70WRkJwmQzPv
	/kMhaqitY1Nljc8wi71eN6CbNsZ20UUIgQM5kFuh1VnrfNJUs2iSclmdJlSctcWRky1yOMHjtUL
	YG8SYJCBJeFIcY2JKBFE6c2CjpuJhXljD/tXv9hJLCsYHcpP96LDdyJgCNtu5SjBVKZIEbenitL
	jxfAbSunLu/mTh04/wNiqaBwQaphgTRflItf7/usRzK6+EJL1w0mgZadtBU0wa2aJAO2ZgLa4TM
	wjP8sLdjN7qrbtVojZ6rmc5uiZxqEfKYHCe2U7bNiq4MFaz/OI7XrGvGpE0sAmZIwAtWFAJeW8m
	ytDxsaMGxe+50H6vzykFLItUOfNQ8moBqFtGlT0OAPjPPr0fFLyMdf/WmkFiMUdrwFj1zNM297Y
	HpbaWvNX8nQ==
X-Received: by 2002:a05:6a20:c902:b0:3e2:5d77:4bf3 with SMTP id adf61e73a8af0-430d7b5dc1emr24658608637.0.1798637412800;
        Wed, 30 Dec 2026 05:30:12 -0800 (PST)
Received: from andrew.office ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff4bc34sm285058a12.3.2026.12.30.05.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:30:12 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,  "David S. Miller"
 <davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>,  Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>,
  netdev@vger.kernel.org,  Wells Lu <wellslutw@gmail.com>,  Daniel Machon
 <daniel.machon@microchip.com>,  Willem de Bruijn <willemb@google.com>,
  Qin Jian <qinjian@cqplus1.com>,  Qin Jian <qinjian@sunmedia.com.cn>
Subject: Re: [PATCH net 0/4] net: sunplus: fix leaks and NULL dereferences
 in probe and remove
In-Reply-To: <179863711081.3287.4611571988647691365@kernel.org> (netdev-bot's
	message of "Wed, 30 Dec 2026 13:25:10 +0000")
References: <20261230131828.532340-1-ag@ffroot.co.za>
	<179863711081.3287.4611571988647691365@kernel.org>
User-Agent: mu4e 1.12.14; emacs 30.2
Date: Wed, 30 Dec 2026 15:30:00 +0200
Message-ID: <sa6wloquc9z.fsf@andrew.office>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

netdev-bot+sinfo@kernel.org writes:

> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

These issues were discovered by running Sashiko locally, while I was
making other changes to the sp7021 ethernet driver.

-- 
Andrew
