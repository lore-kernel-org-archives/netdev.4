Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610487;
	b=v069ePUhXOdree/zN4g8K1NliNpo/hBdyptG4fIfC6KoEAQg39j2spR0YGL+gZ+te1Pu
	 edUrHYdaJS/0akbqXtXlWY0GQrTzAfFz9Zxii2zZuy07ZiBKCi9WiukwxrxA5O90fGz51
	 7W5dlCQKmonukrVcVdChAn8xFnkuiJ/HGU+mhNoDTGi9HCuuItfLGoYqI9vhIDepwej+e
	 hr8JK8bEhUwl0g9fWmD+YiW9avNZwBesivKhYkIFTQteatCiIpL18NDn5uQvmRz1GjMTL
	 Nb7W8tUT9FcnBGYoMmgQSLes0uai+ueg0LFhnmLmcCO8kUO9gZUHO4lIiH2WmxmKbpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=nYTHRcY94noZXLft5J2zupYfAVPaH+x6qGTzbiTD+4c45LjcpPkmlDsHMNNrUEgtT7wP
	 RyWS+To6Wn8al9PQd+8qlhLJKxRB+wm5iy9knIK/gW7sUTU6cYrKVL9O73wxbgoj2rW1e
	 fACcWRnVoeeM5R4ls3RMHhPgnuKH+VsDCh/kymKv1DftAKF984a+b2T6U4kZ8xa5OgDC+
	 TsBk8wIzHmkC7Oij5zZWonnMVB3oPyxfsHJYMw4tisMbL2c8jXyB69kOOn+m6vD5twjNN
	 nfFWJtydQpmNLMEWNJcUJwMlh7hQsdkyovYEdlec55Fg3WcHWtO5gx3gZii+7rNzUlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbyKneLV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0D7606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbyKneLV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE201F00936;
	Mon,  7 Dec 2026 02:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610487;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TbyKneLVQqFHi1Ht069QShhfMQx25lCwmZaTqcucxlg15aCjw7ueu37lvS9B2eehA
	 aFlWAokSwYzxq8TmWBk+z5Z6ED+8hF0dTzvk8XbuxWEU9BgQxhBGgDFO/Ifis6TG5R
	 yfPuhdAehzzJhY8AKrdhOobE7B5sSiT0+a7rMAKAzcvHyGxeUwcEtGfJNEKA3tNFF6
	 PmOA0aHlUZIgFi0e/NhcXAH4FZ+moDy3TnbV8bwcmUNeGQ+Mt0YlqAE2R5zeNeDwkr
	 cf/YnnLAIfqR5CLZs19PTqruI2hRelDhPbEN85yJygrr/pv/acCiU4kgHGU/2kUfIh
	 GUzCHvouroErg==
From: netdev-bot+sinfo@kernel.org
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, u9012063@gmail.com, mvohra@vmware.com,
 matthias.may@westermo.com, vega@nebusec.ai, sashiko-bot@kernel.org,
 rakukuip@gmail.com
Subject: Re: [PATCH net v2] net: erspan: avoid out-of-bounds reads on short
 non-IP frames
Date: Mon, 07 Dec 2026 02:28:05 +0000
Message-ID: <179661048552.3307.1204818846708518060@kernel.org>
In-Reply-To: <20261207022418.3759355-1-weir@nebusec.ai>
References: <20261207022418.3759355-1-weir@nebusec.ai>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
