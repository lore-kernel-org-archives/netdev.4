Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556422;
	b=XrOEjbzs+nzdII7WcxGSi9LQcc7AsBHNgpzftSepoYbXTJukomRKeHNCmEx1i6mSVgWU
	 KO6+Sn0k/oCLBCyx5dK5Zy1rWo9zWp3PLi4W0QTDvKTLGNsvYyBhp0fYgwHH968ZXv+UN
	 s7x1/VCwD1Hz7gWvkFsEnzZq2jPZnomeI7ewo/MssxESWCtcCf2L7qeeid/A0c+t+BTjh
	 ZFmH2QunSbqMc9F1Vxop+H440k5g3mjvw6nG6fXmgOF15CRzOODspEpyCGGXEoEHbH8Fn
	 IemQJglTLeVq9m93gjn0EQtZ/CIew5UodF+u1vFI7RbCDjG617sMrCn7LE7/xQFfHGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556422;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iX5QdNKYIRUNkpTVR2BDtNtZrnV8I2fa6jBqpbg7SvI=;
	b=xoAY0Sh37s4t+a3auEslENcVO6476obhHiRQ7Lxq0P3C2WWk6TIHCvVtiGjDI9+FSoAB
	 /SggHdsGxPT5R4MBFEM/mBYDJiEhAV1wf7Cxc6YeSkwS4qy0zDliw1Ohk3wM0zWLSQpLQ
	 eNCXWx/DtW9fEEsRnbP433trN2CWg8JjbwZDO4K5oQDq2pxw6g7W6ImBFprx9jYBLOrhh
	 nRqqErfwsP0rQrfPWDxq3NFHDuxbMlNjUcmDkFhCl89JtXNSMHcuHiCtbHoGp/Jd2cLQQ
	 YZjgltl4XGWNLJGqwmdiBqoxgrz4ojVzxBFs5mBj9C0VmLyOoRc7AffNDpi0/9CUxAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/YQrwJx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270D0606A681;
	Fri, 18 Dec 2026 01:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/YQrwJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93D371F000D9;
	Fri, 18 Dec 2026 01:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556421;
	bh=iX5QdNKYIRUNkpTVR2BDtNtZrnV8I2fa6jBqpbg7SvI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=l/YQrwJxpByaU+f2ZM+TbJieFZFpBAeq1JXPOiY5J/Ca+V+PbZhsoEnIUJ25STNie
	 p1txPpk7d+AaoaWrv9g4u/dAl8AtHDNS5gfZqh4ANXyGn/yi4BE2eJICm4uwDoYOGM
	 Uij3C3mx9cIuA/xTYmIaTZVae0WAWbjrUHZi0bZcaI56ibQSF5TUiL4yKKEPJy5HFC
	 2fWDoAhnYZVvaD3RPHbbwi4U8H02PHDJfST3PrhOaa+AQtKAJDYnVi9Oktppmlupwk
	 T/kP43udQac0ZZRL+G5I4FVtjcTPsG0dPTYWOn3ga8T074Omfv58frh2uZ9EV0EECI
	 q2jpBdwx1BSMg==
Date: Thu, 17 Dec 2026 17:13:41 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: netdev@vger.kernel.org, linux-wireless@vger.kernel.org
Subject: Re: [GIT PULL] wireless-next-2026-12-17
Message-ID: <20261217171341.6dafeff8@kernel.org>
In-Reply-To: <20261217153701.218782-3-johannes@sipsolutions.net>
References: <20261217153701.218782-3-johannes@sipsolutions.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 16:35:20 +0100 Johannes Berg wrote:
>  - mac80211: a retrocomputing fix

:)
