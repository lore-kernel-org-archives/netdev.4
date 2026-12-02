Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193617;
	b=2ulDeSU4H+Pe2ocBOa5p+0aX25zAFAZIX1G7zX5mP+40pdvi+B7b9t6tJgfJdmiVtPKK
	 wtG0QUIfbB3abJtfZY+t9gtDGa6EzXzS4QOLjePJGjZIDqZ2+cwBnr0o/uuiiVDMhiBWP
	 3xe1xM1JTBapDGo8BnZ3UzCamX44zCg/UovgrlCe+kty68Ez0mYlqBhlaZGCB5YjQ9Fc1
	 xRi3R6/7Pt7l2HmSPILDp8tEn6ZCUo8GcVOYPp3+Qm+0/updSsnMDx+8ZSKkOEYx2+Sk3
	 K9sCpVXRBwdCQhrXr53Gpt8PkVkEW+NI9w6VOlU+3/JG/+pruK5XkQrtUxgfE+AnrgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=ObGigeDlmYkJDsPFmxX+qX26bnvvmgrWl1NwdFmG3jr1QZ5SCvCs7nJjEbKt82ngVSF8
	 PgRalqLwMGWwrnsldB8bynJAxpwGHi5WQhlPFOzh34WPNxpdd3w1/z826TUmSHTVIge88
	 dPzjlgXQksElN2fqVE6Sh/Yig2VS1lFWkYo4HkpswuE5QZVn7iHphGU/KENLrkqduAVg8
	 cNLpAdO7XI6+q6Q59HsSlPc9576e4JaHw51RelWEBN5U9/ZOgd0wu7Udo+o3uP2cduSIy
	 iLYZLasXDB25gIPNhRIu+xgB7chPAbTIeYtRopS/Gdyty/Ce8YpnoObRwZaWhVxRFgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAgVBqns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65282606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAgVBqns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1D31F000C1;
	Wed,  2 Dec 2026 06:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796193617;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cAgVBqns+Wi6xoh9gPWetsIGmnvXfhTUbSgoA/J528KIrRY3EDgn+PbgV6hBNbijm
	 1ZeMEJippkI6l51FL4PtisdTrISECBpoYi9g1Fe9lZjDjKcdOcBhTGeXBvUpF/a+dQ
	 LzIJLEzV3kEkFzKD4NAAQjdBbue9KCEri48DXVMMjb3/XgqDg3LsDGM3BvKaKF4NYl
	 PrOYytnPrWcsvvYbMKN8KuMDCJmpcnNOJ9c+/f/gQ/ZSkKjn/7YIj9ak7LJ9NW03Y6
	 fAH64i7nw8MyD/3uXwH86+fJr8kK9/ija1t/pEcFWtHx/swA+PnmZicMyI000xWOHA
	 YLsWga3igxMSQ==
From: netdev-bot+sinfo@kernel.org
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: cai.huoqing@linux.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH net-next] net: hinic: Zero-initialise the VLAN filter request
Date: Wed, 02 Dec 2026 06:40:16 +0000
Message-ID: <179619361611.3305.12588558881347033131@kernel.org>
In-Reply-To: <20261202063408.3593368-1-ruanjinjie@huawei.com>
References: <20261202063408.3593368-1-ruanjinjie@huawei.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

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
