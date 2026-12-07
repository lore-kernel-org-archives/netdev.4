Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660195;
	b=Lnq/e0TLBZGyn4PPIC7KSpUjVySYzsXkW/dXE20Gl9L/f8PT+Axt12/f4GZrzrZnfgLO
	 3LkiXGk/Uo9S4x2Plu5I4gx9ut4TsNge/VuF9qH/FenskLht8yGCifH7JE7jrttvEan45
	 F0yqoeKEzAYrQ6EkIeXDM/rLvmkm5wRQu1T75Cu62mEHI0ZU09vbULw8eEzdf2dB79xGM
	 YPNzxqvOj+UerQKHmSTTJ7yu37eGxlSUuz9nItPZ3CFXZMOP97n3PYHR5+57k1c5t8HHs
	 nkWiXBK2vkUVg/MOiR3ZUI1vFXwEWsAyJVo1BL0WHbS1XPh/Mp4Ce9V7RNxc4nvNEQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660195;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A28Xj+NcIftLYs3M+8ca/sOWTqt79G4auyFxmZ6VefU=;
	b=bz3I4diUSdegGg3IE/QAJIbs/ktpXjzedxhfnyjgcECdry2UiirtmDh50i4TMk2yNSdC
	 AFT08+q6fFFs3pv7wNKW8VPPypR6oqBiUiz6KSlQr1NlswVnNFA57OPqKBfn2watVjYzR
	 prsF5rlFmiQ4FmP4P8vqBfhZB2Ptis3k8su3TgGo+dWr187NFgNBYUOhNFGKVmcmLcKwT
	 ZE/7X4DVIb1S88QM9D00fzMV3OslcmoD+TBzfm9+m36LPF1d7Q/PEWO0xv+Nflgpr5iBx
	 oDl2ZULuAIBZspJBYiTF7BZ6brE2pXwi4JqAMdxZ+KY6R//o0mNcPZRHc5QFwrkQLCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXdyw0hy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B36E606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXdyw0hy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16251F00A07;
	Mon,  7 Dec 2026 16:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660194;
	bh=A28Xj+NcIftLYs3M+8ca/sOWTqt79G4auyFxmZ6VefU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bXdyw0hyCyCcTbMDZI5tTp0w8MJVag7jCIHy5yY4KproQhtHDoe0Ui/Mfs8T+S8jN
	 7r0yU0Yo4bVmcgmQuB3B/6i8QCrdoPx2kJRhkg4IcDViY/do6uciagDeFycNw4levc
	 9q1Le2ybVWHwG7X9jbe3LgKM2dAl+FUkDPioPve3zmuw+KqfU3v0TFryJCwD7zZNpL
	 4Ub9Fba7wUuikgwk2acVydBp9j0f71uF7syLKfmMjTQPilOVFWo87yHS9w5PPnhQMd
	 FGgTphdXY8EO1vSIEQ9VZ3iunAilRUM5+lBYOAJt3pSO1h/+j3ZyeMqHqOvgm/qJAS
	 HIvLyIO1/12Mg==
Date: Mon, 7 Dec 2026 16:16:30 +0000
From: Simon Horman <horms@kernel.org>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	richardcochran@gmail.com, rmk+kernel@armlinux.org.uk,
	vadim.fedorenko@linux.dev, vladimir.oltean@nxp.com
Subject: Re: [PATCH net v7 2/2] ptp: shut down enabled unassigned EXTTS
 channels on unregister
Message-ID: <20261207161630.GL192805@horms.kernel.org>
References: <20261127-timecard-core-v7-0-ahmadexp@gmail.com>
 <20261127-timecard-core-v7-2-ahmadexp@gmail.com>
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
In-Reply-To: <20261127-timecard-core-v7-2-ahmadexp@gmail.com>

On Fri, Nov 27, 2026 at 11:20:37AM -0800, Ahmad Byagowi wrote:
> EXTTS requests can enable a channel without an assigned pin. The
> unregister path only disables assigned EXTTS pins, so an enabled
> unassigned channel can remain armed when resources are released.
> 
> Track successful ioctl and sysfs enables under pincfg_mux. Clear the
> bit on successful disable, including when changing a pin assignment.
> On unregister keep the existing assigned-pin cleanup and send one
> disable for each tracked channel, before disabling PPS. Do not send
> requests to unassigned channels that were never enabled. This avoids
> calling drivers that can change the pin mux on an EXTTS disable.
> 
> The calls still follow POSIX clock unregister and precede PPS source
> release. This patch does not change any driver or any pin assignment.
> 
> Developed with coding-assistant support using the v5 and v6 review.
> 
> Fixes: a60fc3294a37 ("ptp: rework ptp_clock_unregister() to disable events")
> Link: https://lore.kernel.org/r/179579937848.3135.14198689317939903929@kernel.org
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

