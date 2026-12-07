Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666460;
	b=Pm8KFc0RYI4n/Oa/6qgYOlTB1z6u9WMBhj/WfwSVi9WBb/Eef89P5jz1cGN0vFYuju+Y
	 ZCfMMbsV3hEOKaUV68cqEnYDmfrgYdTcYYJ8pg/pB3xRia6/xvXa8+I1gKbPT/Ce3WEgt
	 R0oK/2oMwz59mRNde6EFsxWzvncQ1P30FN4wzlgam+B/WzCkGxTqWxXTOQi4mstZOf9nn
	 iy+nZ2nSk0dMeU9OAnWsl6tD5TFCetNDcbgUormdUG5VmB/H5WhgzyBAMzDopiUpfUByK
	 xw8uYtUH0hl7ACSUGbRx5uQqv1z2wnhAU8Ob65uzJm5swjimdKTDhid/30Ic55U8uTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666460;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=seIjvBes3fiB9kpptzWKzs91BEifW7odXV2K9C1FRVs=;
	b=plYLEa1WLn1jznojVYX49vQJOUr1eyA+yOV6mwRqgZDK1VEqG0EzfkCHMnTrXFS54aZx
	 n8ZwPR/QvXd2AHLUTqScOR98whE5vlMu5jvksK30wN5oUXNFMZtp7WNR1UgpbvX7ccg4g
	 XH3qegCCOO23UmzP0wMlLzJrjKigOjw5UGkMkslaAWpoeH8gg+VRtmAVynta9H8+lHkta
	 9CTE1IGEwMYf41qcAvD0ayxjCi9tFJixAgaCa1o/ImSgm3Jww3khRv3xy67vAh42JQm2L
	 bkCCAOLju3X8WM2993jmRZ5iSOvRW1bjy7iWNmzRbqnucID5Xvq40kEyqtO2rNms8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2WUoUwy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072C5606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2WUoUwy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996E31F00936;
	Mon,  7 Dec 2026 18:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666459;
	bh=seIjvBes3fiB9kpptzWKzs91BEifW7odXV2K9C1FRVs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i2WUoUwy3JPDVkz47VL39sn5canuOCGot41zzCppho5xrzJ5MaM9DS8yZfcc9sETf
	 HvDTOAFFFaoj4vrEgwtdRwbZzNk0tepINMun1XdRGepn9quW651/9o6YaAIeEMNAW/
	 UMcTXAF575zM0xK4WCjZDu85F9bFmBZondYOHr2/iHb0oXTUnhq1J0iHMyrevu82cR
	 m7mGhhTPlU6Dfq3SodmQKncQjL8LwB5UnFDykgSEWHuBQGPLkPrkIOubUEJPs/mxU7
	 /sKUlEJ9Wb4cp55iCS+/syfJmlpBUDtM8lR75bGpUMtnwBEfjoSwHa+ufNIzTO2Sze
	 fm8Z8KxnYjL4w==
Date: Mon, 7 Dec 2026 18:00:55 +0000
From: Simon Horman <horms@kernel.org>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com, davem@davemloft.net,
	edumazet@kernel.org, jiri@resnulli.us, kuba@kernel.org,
	milena.olech@intel.com, pabeni@redhat.com, richardcochran@gmail.com,
	vadim.fedorenko@linux.dev
Subject: Re: [PATCH net v7 7/7] ptp: ocp: match ART DPLL frequencies to
 selectors
Message-ID: <20261207180055.GQ192805@horms.kernel.org>
References: <20261127-timecard-driver-v7-0-ahmadexp@gmail.com>
 <20261127-timecard-driver-v7-7-ahmadexp@gmail.com>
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
In-Reply-To: <20261127-timecard-driver-v7-7-ahmadexp@gmail.com>

On Fri, Nov 27, 2026 at 11:23:02AM -0800, Ahmad Byagowi wrote:
> The ART input selector named 10Mhz is recorded as 1 MHz although the
> pin advertises 10 MHz. ART also advertises IRIG-B and DCF77 through
> the generic capability list, but has no selectors for them.
> 
> Use 10 MHz in the ART input table. Advertise only 1 PPS and 10 MHz on
> ART connectors so DPLL validation matches the available selectors.
> 
> Developed with coding-assistant support during review and validation.
> 
> Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>

This is two problems.
I think it warrants two patches.
