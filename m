Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660179;
	b=tXG6BteFlvNSlbpX0+/9e/YhEriIi91Am+0TxIIBjm7Ns9R1YuXggs92ZUW1va8OzKrh
	 qHepVD2UmjBoI29utI9MhSvQsHbbicHZHiCYi30eanay0eoNC1PR3jFcaBFdoN4e/mgyv
	 KcaVYPHkz2kj37q+upBPV0mJhN40e9eSW1LgDy0rHuVRfsjvN0e/d3V5JRJ4a6JAO4z8B
	 TvCX3Ja124R14J/xTs1rELGP0T2kjJ7Aps2a1yRgUTj3pyVSBDTaC55UdOGRT04iiNLIR
	 eZSy30vC2amZF0xdPZRC2SCP83AiGvfUMCsYJpRf5zSFTQyJgcQ5kzpaeRqL7NgO1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660179;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7Qf2CTrS09CLFi3nMQinmZ7KxAZdPLk6zP6BIGN3cPE=;
	b=3anNOTZx1lIEv/KOAAElZ2qF2cKGkBcv6HtzjadhF5iqPlbCzfMyG98/aZIv3C2vq+U9
	 njzWMxrD3cuyGLJjVPwcHOkB0rHsEj1m6PM/KzP6HkPt2euZVGkuWoqYCWO0yWgfpGodY
	 FQ2o863HMzINUsFmhQw3jlqoYGao3Wn16GVol6BvtL34Niqq6p/MI07/aaAkRM9Suv9/A
	 PSlmKnUn9So3qk0TtkirC0YOSX/wiR8qWHAg0lQd/98XHSGHkwtUVreWhkUGtOMjuHN2t
	 RFPA+qL39n7YEAK3JBbq4OerwAOmGcV63VJjG3lXqAQkVJoB9E+6eWtCpRHPVlqJLnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0IOISoU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD8B606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0IOISoU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012511F00A1D;
	Mon,  7 Dec 2026 16:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660178;
	bh=7Qf2CTrS09CLFi3nMQinmZ7KxAZdPLk6zP6BIGN3cPE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E0IOISoUwdbdZ13ThEt+OJ3x+rjk3NDoGQMbOn5eBUNK8gzVsoqa8nOPBrMB2UltF
	 jy4JyQ/XJXMorBni1zT4Cgudju/ejhx9wWbmWQYjjCxxaM2YW7eUsE3AJOUauFoswm
	 RBCHfj2iVU19Ra96SUMwPmaFPTfk1VuI4F8sMLV87a25DzxjRatN3zGVjXV29ajjCm
	 qwLUms14fPj+N3HmcnihKCiPpycK7Zh9Q9OmZTjc7zKkp0K9nmTMjiDGCG74QjmHCC
	 L7rqEGDlxBrC/iIHQcs5qNnHTYOx/z7qk1H5P6jC9AUir1pTWcppZeoohB1lPGFDlE
	 rCtStrY30wcsA==
Date: Mon, 7 Dec 2026 16:16:14 +0000
From: Simon Horman <horms@kernel.org>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	richardcochran@gmail.com, vadim.fedorenko@linux.dev
Subject: Re: [PATCH net v7 1/2] ptp: serialize sysfs enable requests with
 ioctl paths
Message-ID: <20261207161614.GK192805@horms.kernel.org>
References: <20261127-timecard-core-v7-0-ahmadexp@gmail.com>
 <20261127-timecard-core-v7-1-ahmadexp@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-timecard-core-v7-1-ahmadexp@gmail.com>

On Fri, Nov 27, 2026 at 11:20:36AM -0800, Ahmad Byagowi wrote:
> Drivers may call ptp_find_pin() from their enable callback; that helper
> requires the caller to hold pincfg_mux. The ioctl paths hold the lock,
> but the EXTTS, PPS and periodic-output sysfs stores do not.
> 
> Take pincfg_mux around the three sysfs callbacks. Leave existing
> validation, permission checks and callback error handling unchanged.
> Return -ERESTARTSYS if lock acquisition is interrupted.
> 
> Developed with coding-assistant support during review and validation.
> 
> Fixes: 62582a7ee783 ("ptp: Avoid deadlocks in the programmable pin code.")
> Link: https://lore.kernel.org/r/179579937722.3135.2568812643544816671@kernel.org
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

