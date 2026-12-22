Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932035;
	b=n/yWW4f6Z9Vd+3l6WEi1JwSufKsMs9Qvp2IYVNmhVBrIR0RKeLcnrniazWSYSIF6+Pbd
	 1Zmtjxo4H7uHfk2vQPxYBHyjUhPOb20Kex19/3xp+jH/byNYGWRG/+U3ot+4dhsUAh7Um
	 kddSHFaJ1V4Sl9rtgO/U6SSPmqdUpO/ukJt4sQNHY+tqn0K722OTENE5FvHcBVFEWPi2f
	 0NYM4EDkVGzMJk7r6HXSr9TmyqLLRMiisJSaLxHZ0QXRkOE5KYP/nsrGkgesVItLL0pIj
	 q514e+P+ck+6bncDT+7FepJZ1mQ84/Uj8pxUZCjKifDYn4qUWtNcec6ReVuzmEecvAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=gJJKuvz8Ksv7Poadxix/C4lXSnv60H4Wt1PcfK+e0DtoMJ5n9mET+mLwAjHa+yGZz6dA
	 yrR2m/8+GJ8/gc7cKKhNvJGtkER+emoVDDc8ok1BRjhvmkpU3IzLeo3SXJcmpPyouE12V
	 3sRPaAd+GzPUDImOnUpRzhghffB9M5LqtDpCbhTHcfHoXmO454XkEiZe3DVwrkNJhj7Cu
	 g+gdIbjSwznIZ28fKuXG1VAzN4DIOzUXqzRpuLUYIA0FvsO9yDJI+7Q6N1UUwl9p89qob
	 lvoQtqmW/hAdd7V/tTJDEVpfABPiLJynwgPJ/zHLeLTkEVJJiNdZuz6Jf4MVSjf091w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7SC3wwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E89606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7SC3wwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D9551F000D9;
	Tue, 22 Dec 2026 09:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932035;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P7SC3wwvTbTd3DVveo3iLoKtl5LmLG0gNBs7g9FAFBwgn02uj2IyTJWWoHWF4zcda
	 USEioGNzBlfV1k8JmYqihTrvxqtBqNiG+3vgPSEcs1N1m0+jY/FvGAuB/Fqa7wedo9
	 8KHLRIUzPYxvhXGloBiGSAa/MlBJcKqw9Nls7Jcdeu03B5qMy0O8DWMCxBgNeQHDnz
	 HEClVDZPGfoeOWo04XCmgv6MEsRUVyG5OSv/gZ/eHFrj42UzHipcQZHJLrpWEz6KK+
	 TKEZ8gN87cOrt0WGqKoOrbmcex1Ef1hBnrhtS9F4bGZFnczDCX8WD05WKvWc08u/Zy
	 Qw0k8dGm/wLTA==
From: netdev-bot+sinfo@kernel.org
To: Harshal Chaudhari <hchaudhari@marvell.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 marcin.s.wojtas@gmail.com, linux@armlinux.org.uk, edumazet@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, hbh25y@gmail.com,
 rmk+kernel@armlinux.org.uk, dingwei@marvell.com, salee@marvell.com
Subject: Re: [PATCH net] net: mvpp2: fix false -EMSGSIZE in ethtool rule dump
Date: Tue, 22 Dec 2026 09:33:54 +0000
Message-ID: <179793203404.3287.761378585527721871@kernel.org>
In-Reply-To: <20261222092854.406480-1-hchaudhari@marvell.com>
References: <20261222092854.406480-1-hchaudhari@marvell.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
