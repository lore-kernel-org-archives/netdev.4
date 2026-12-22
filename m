Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975561;
	b=IHbXasduiflBvKIbfJIrlKG0JzXAqs86qY8oecXNTAzxtN0W3xnp8b7VyaOfNwzfh2MU
	 ukSsp+x2sXSaPYfHtp+5YBcAbkEL3IgDnwTuvF/oKdAh4IoeQrPiOSOs6KVfJXdbRn0NY
	 qexD0UyAUf+Jaex5Kjzq9EN/46i6XFtO/DXcaYNGVoFRoTM5UfTsxxdeKNsyK0NrwwBKR
	 aV+Z1ug/bW/TX0/2SpxJ1FhAeOF1rHqvJYS32N0JjwOg4adlXm1p/k9DfQLYYrxJAHqcU
	 vAIiqU7soLOBOQ4YhjCUkLAXedKLLqd4AlWd4GPUXtplodyBq84GsU++iraupfFOqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SbXH17X+9BNyYvEuuOJunM84mydRQz6bEYm20TtHAh8=;
	b=qu84v85bgkHf/mvwFRqFxpnvcxovuaENi9zp5/ORQ0suB36QnCR8EetXF4aObCgBDfGm
	 LKO4kEQpx9CHLEjHP5S1FKY6vScYCCx52SdEwnxB5dVEifvysCW6HYOu2qwkyZZUuypZC
	 dpT3HX4cvXASyZTsBsxQDPs+uh37pacuym0JXzVCvEAJpD7fjQV82K7P3pxiQwbIzScg4
	 2A96aCUUT0+zdgLuBMy7n26lrHf38AAiAUbnCk7FW/dvw6/t38eTboKk/GpLrE6/kuSFV
	 CDxpmTgFzkombXhH5NLmOmV6GYi1GILjOSqbPnxqoX+u7TCDPWPMBT11ojs/RzFUp9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GoGVnFKx;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB71E606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB71E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GoGVnFKx
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1689823c88.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797975560; x=1798580360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SbXH17X+9BNyYvEuuOJunM84mydRQz6bEYm20TtHAh8=;
        b=GoGVnFKx/00EqfAORxXhKitMdurpo3qNwpg18gK+U4qedg3ZF4nToDkqeECHOEtSDc
         UuMiSzKxoNTSA0gxrHY0OW+Qm18sqKAjJ/dnBAgGjVlCtBPC9mFwVB4GchJXd/VDq0mk
         9h/mUr7kQZqYNA5vFoYUHsZYVcAo3b0jgTWatnQt0FI9aseCIeDaMIWJ2cRrhDvO47nX
         S5xh73O5hphTGcs1w1SEhF76Y7K1IxWpi1386rtiFb7komzSrxyKbGb8jPtjrvShtSDr
         6EEmR0Dwlnw9XLHRI05L125uV2YaJNH1c4+ERjrGg3KwLeymhjX/KGf47B0F8mwkgoRL
         ZVQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975560; x=1798580360;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SbXH17X+9BNyYvEuuOJunM84mydRQz6bEYm20TtHAh8=;
        b=EQmUPs6/txK+9XnCa9OO5PwvOB8lpHzWnGY8j7xBFzslwvLJ6bonQWPa6nkV1yFy34
         lKW+ml4ZLD/WYzw8OSaHqDvhwBB6/R/87zWnidgT6wEe1lr5EmIYMEuHAXLD7mBVtoNW
         /v62RYQFf2dPkwJQwxtGEmdi5rb/dE2Yhf3LJVgRUxbCO5CB5nvRDL8G3S4A5xRseMBA
         eVRhIovhZis63XpSOlb/iw/qO/c56P9AZxr3xeZfC4/TrA8JLfLhJ4hIObPX1yRJOyt2
         cHy7quGz3aaGz+7gndrf7WQSSX2zQ/jZSrRFuxs0jibKw7eEljjjO4j09xGBQuOzhqxK
         UZ+g==
X-Gm-Message-State: AB4q+uFw5WKfYK4/kwHfhDmyjA19hJi37W8TFrpVSnyx/rY589a4Zwqt
	woQ6C7qabfwMq9NagVj/ba/12paRUF4WGxnF0cWRmBRaKFBjw5kRfdm0nKEce8fHl7/zdv2iWmc
	ZccctwJA=
X-Gm-Gg: AZFdTZfipDonGlH+ZtzvgWIT/0AUM/APzOVwAaN95rvd4catitn6XUZsbYEN/LxIjbq
	75Bft2Z+dWBsGzsGpj2lypsvg7Lcyq9ovgFXe9MZhAbNEdCGShHNzgXNS7tDy0wTt8AizoDuPhj
	WAOpLEcCVbpsKyIgtpM5QQ2gcpekHl+orsM7C66Al/r1sJTGmC1APoaBVzR1eiYooT0S9U5X3jL
	XGMCgSHswBga4pnNU9oagikF1UkCemTTNDUDfxuopvpbbHK3g/ZhJnz/drN6RZ12nNvFa1k456N
	DwBzANEIw+dUh0aMOTgP7fnwD5QYvDeE07+Sx8npFkVX9W9tUHD19Ba/Nc/aztRmyH66J5ikAFb
	GzWbFmqzAUYUzsvaOyYevSI2QfvSqWCop/5z9DWFzQ22QJU3aC6QnOjh/X4xHhtfEwqqIxjCrhT
	UNJmjn9oDchZjgaoX4e9kVZqhJ8WOmCuyyq/urqpwkGenJnhyN6BjfI9i+68VUKYjjk2xzVboek
	TZgWFgMvcASycrxOOaclrEk0jrdPgQpu66DIxDDEka8QpeLlnPk1m0nuoU8HI76L+OhUMbkCSt9
	64GwYIkcQMKc7pixro+1HZg8f0pNA8Uzi2AkL9F74Ie5rT9QVDGMIlSIGgC4a8Tssh7Ps8LeuKJ
	VbP29JYI5JRah8SjmxshTK8KSgDlTMC3o4R53lKxgCse11QBvONgmetHNijWFhoSbxTqdJynYC8
	KsZ+JY5QMHyazTzjHkGTk=
X-Received: by 2002:a05:7022:b152:20b0:1c3:4d6e:9746 with SMTP id a92af1059eb24-1c9b8376922mr3001394c88.10.1797975559888;
        Tue, 22 Dec 2026 13:39:19 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm35718921c88.1.2026.12.22.13.39.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:39:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	kuniyu@google.com
Subject: [PATCHSET 0/2] Fix missing iov rewind on error
Date: Tue, 22 Dec 2026 14:38:14 -0700
Message-ID: <20261222213917.288217-1-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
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

Hi,

Ran into an issue on the io_uring side, which stems from netlink and
AF_UNIX not rewiding the iter on failure. That's inconsistent with the
norm, and also unexpected for callers.

These 2 patches fix that up for both of them.

-- 
Jens Axboe

