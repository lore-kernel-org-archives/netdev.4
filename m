Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784164;
	b=Dd2AzAnlPFMLIwWUxa4LOI4gf32cS+KOws8EvSWPaAH4q3SrNgLpiBMRjDxu3vj0z/O5
	 n2rWqDONeJkOPefK2GQLy3TcMontKVMuVGM3+Pb4a2MFXxY12daie5xuRN49+CHtDGO9C
	 lhZXZZ7ngW37Yc83lnDLMbfIr8aJcg6gZnERysmAImYuEd/uDVBt9WvnUodwPUSJBqMWM
	 n6wsRWjHV/OTKoOenMsQGxgNEtSyg2f5YTq8tLlE2AF8uSAxnEX+9gqXagrv2Ug+82AtG
	 wKV0Sw13+7bZ+UyyZ+WJMDkpMeMfHBuCdYRrRWCMfrAU/x1xypa6LkY9XfXQMEQvxng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=InXJ21jLa19XopzX7l1rbnMQbVeEm83/Bh7GigsxbMEDXKIxAfGEt+X4QkVLV0MDjuYi
	 294VlwnFIpZN2qAAqxUt6wpx4uWdS/xnzN+pnGHLTX6YgMzgO0N4+6TxBJVHwa/QFS1NH
	 TD4332/6R0fkesF9capqxr41OXL0R9Y2Yo8FJOcdDcdNEQJsZoypFLPX9xukUcMpP9zUw
	 ega27+vt1/pf23AXPR0KMP68k6/sQfTJssft9GJ3cFifKjF2EfAJXuz2611S36mbQ8+AY
	 0gK6ottF9bzLhIZZco6eS+kbXXnUe+4B60SUFeywyHbU97zuexOnor4GpxHND8fbxjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo8O8pnk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E069B606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo8O8pnk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD9C1F0092B;
	Wed,  9 Dec 2026 02:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784163;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lo8O8pnkFsDT4xRNoS+85plJriMlxIwxwP4tkFlcRDWIWtTJ48kHvv96xSJUbcbNk
	 SpjDu+Fz+ACwmOeOqZ68zHsX8BOBw2h6JfaDPMDH2CdtH5D8xAAQF0glKN7RGaeNPw
	 Xaksh3hd4kQJoFsd/sOgkX2R9CozJX3ZHCgFzpnfgA85KoFd7gdCNRrM2ah7BIAQWX
	 lY9Z5IOav9cbC7t/2AANHcCRk8S1aeKfTFXQX/Yfk711PNZF3aPtemXxVEuHFGP7Gq
	 X0t9kabC0oHx+fdJt2xU78rC6am2/cqjO6f9J1MPex1F78IsGwFT9XdTUdVGa+Btja
	 1yeiIIx29u+oQ==
From: netdev-bot+sinfo@kernel.org
To: Linkui Xiao <xiaolinkui@126.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, netdev@vger.kernel.org,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Tim Fuechsel <t.fuechsel@gmx.de>,
 Lukas Prause <lukas.prause@ikt.uni-hannover.de>,
 Linkui Xiao <xiaolinkui@kylinos.cn>
Subject: Re: [PATCH net] tcp: roccet: reject bic_scale values that overflow
 cube_rtt_scale
Date: Wed, 09 Dec 2026 02:42:42 +0000
Message-ID: <179678416234.3307.4079431848974479851@kernel.org>
In-Reply-To: <20261209023559.39919-1-xiaolinkui@126.com>
References: <20261209023559.39919-1-xiaolinkui@126.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
