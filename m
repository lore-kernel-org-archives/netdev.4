Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476792;
	b=aG8YbITscMoWV/WR0U6Auzwn9UMbVgC8K/2aIC7Ncgnc6ZtsFkC4Qi3/GnzvIiMFw5Dg
	 YlUH9KPASIwy+Pj3gQNrD3q87RfKJ5fyNLmj9rcCIY/fvLp0unjQRCj6hOhd9I7LcIVRh
	 UTX+yladyIMrSr3izfJpQsgA8W1QCIgXWMeLxzHGOpBwnXA1CSj+qsAQD3di6/MNJJQ/j
	 HrFFnWetJ4zGzYy7hl7cggJDmeHPUSBL1UMxbzlLLzrtwDVjul/+UeOQCgu2V+ha9va9N
	 jwf3yj9IybthRkCZd3tt82b8LJqFxYnOyGY2CuoMc0jVR/VnfM3uq1LWghfnP9IX1Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476792;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Subject:Date:X-OQ-MSGID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2lPNHJTFsP05djtZguR2rfQjNkWWZYC7QVpV0e+UCDw=;
	b=B1619XwT3wxRLeuTxef7IcVNenr94c1je7wEK9NjtXex8uqOgzgF/vIF304geRLTl2Nl
	 pUA0/Dp/poKJ7Y2E9fIWEsiuCKrigIURM9PwCnj3OctMsjCifJx6x8n3KyioMaPpWyIVn
	 iPdFLRnsXdfaYNYO/6orXF64tLLiJpbX78yAWuVNBsL66zYGZsMEYpL1pB3Nv/tC6m5gX
	 P3Ye5qLniSdFi+duR6N3spGofWV6aepZJhn99z58cgtPssIi4Ym6R+dZOK6ijf+eWVtAe
	 APr+lpsxfqunvK0rzqJ+cccIhScMWVa5iLoFCOyrUeNK6QYUw8AE+kPEOpsyJsFjZUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ex6JB5Kx;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBE2606A698
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBE2606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ex6JB5Kx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798476779; bh=2lPNHJTFsP05djtZguR2rfQjNkWWZYC7QVpV0e+UCDw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Ex6JB5KxaM/h6KK3bZ3CBgKrK/DRdnlAYEIpjfiATKm/sKKVweBBZNQWH8QCXsHIu
	 TY2l4xL91OD9iyhMRGabQEQHONnlkSzya2Q1tpMLgEvPxibzWchoUWPZs69HA6tl35
	 WuOfmUfcTvd3ZHgcptYQzruMXUoYFKZ7SN44SB7E=
Received: from martis.localdomain ([218.26.158.200])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id D2E95A83; Tue, 29 Dec 2026 00:52:46 +0800
X-QQ-mid: xmsmtpt1798476766t759u0dgk
Message-ID: <tencent_7F20FE219972F1D56305F3E22FCDD6AF9405@qq.com>
X-QQ-XMAILINFO: N0dsGtEShYaOQwsJO+N0Pj16Gf9FbeLEJyTQcdZm3kxYru6iVAP13KY4GplymT
	 v9lU36eLBMJagbKCYnR4iyu6MMpp8IMspEt90poT3uUVvR6QJ02I1Cnv9m/WLOPOaiFf3bK/GraN
	 VOrO/BjzRUKG57DAh5oHPKLAIyhmaAz8Y8oASgkA7DWev9nOqAlECi/h0EtOZ2cRXASP9cZOGfuW
	 viRwy3n/38pOD0eQW5A0y7CyJl1R2nEe03apHvghHoPNp2rEsQuLStHSCwfM+KB+qEOpMzMlcFKs
	 9ExTqKE9iktkIGzZZOiUusUWJVOUWdn6ZS17eRn4FeYdT/wxCIpQVogbqY4hi/wmdsv1Gb1o7pCM
	 mMkmjoD3kyxmTP6nMEU++2/41uZHHuepEfbKreBMdwz7770HuNuEAbdUbS7gYsFsYEz363MXkRPp
	 US+ygNpjQJPOBBr9PA5pcefJO/WwhZz4miUEDT1vIIuGDVEpib8RrvxqlpON62Q6PSVVzsS8kjeV
	 F66tuORIJBB0wP3dEtKPj7o5+hfFckyxr68mCzuMzEjSsp9avfjELOwFEoH4/E0Be2KnynC1srIk
	 qaz/N6vbMTMRPIGcLAUUHjuYHSVBSnyTH/CDymHn/VAt5PSt+MCMYzC9Gk7rga5IPrJmQO0PfVA3
	 opEe3NLfv4PzOKFLfIWwgCFp6TBBat47MjbRFXhDaPEKSmymQZuuyn6n8bVwZy8oE4RvbUbn8D9s
	 8BjUP6YJR7QUzwiIShdRDWGDorAxf2KJKD6Fcc6phBzUAUm+Z7iBKrtnPlObE4x4kAcWF08KsGgE
	 5CxN3u8bj4QZpapVaugFo2Y1QmlSof5kudiW2vVgzOA3497edJJ3vr8TkPx4CMuqxVhuAQVIhUoI
	 lUSEab7k+KxvXxUUo1pa3Dc7FCb6BNzKAs7ZP7t+n8EGgl+zTm9r1MzL3p08yNCm4r2XYHE28WTS
	 CPDDAl1C6jMv+th3N52+D86pWIIMV5UspdebxpXYFMCjO4XiK3yGQXCuYw39S3YXR1W/8OcBXnd6
	 UWl7kV95rWwUs5BleVTfm0G7fbCtx3aL54fvL8epeAUFcNHMOlNVl5wzEscThHHCepq479Ogrr7v
	 spuCENebFnk9FXpMhZlkPKIPdCaYsZ1UzFVer0
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Haoxiang Lin <1328216639@qq.com>
To: netdev-bot+sinfo@kernel.org,
	netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net] ip6_tunnel: validate inner protocol before copying DSCP
Date: Mon, 28 Dec 2026 11:52:41 -0500
X-OQ-MSGID: <20261228165241.45978-1-1328216639@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228163737.36801-1-1328216639@qq.com>
References: <20261228163737.36801-1-1328216639@qq.com>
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

Thanks for the check. Here is the missing context for reviewers:

1. How the issue was discovered:
   The bug was found via manual code inspection assisted by AI/LLM
   analysis of net/ipv6/ip6_tunnel.c while reviewing the receive path
   for ip6gre/ip6gretap tunnels with "dscp inherit" enabled.

2. Runtime verification and symptoms:
   This is not theoretical; it was dynamically triggered in an isolated
   x86-64 QEMU/KVM VM on a kernel whose net/ipv6/ip6_tunnel.c matches
   upstream v7.3.9 (and source-verified as still present in v7.4).

   Sending a crafted GRE packet with a non-IP inner protocol to an
   ip6gre tunnel configured with "dscp inherit" causes ipv6_copy_dscp()
   to write outside the inner packet data when no linear payload
   remains. Because the write lands within the underlying skb head
   allocation, the minimal trigger alone does not produce a kernel
   panic or KASAN splat; the corrupted metadata byte was confirmed at
   runtime via a kprobe on gro_cells_receive() (data - head == end,
   len == 0, non-zero flags byte).

   Detailed reproduction information has been shared privately with the
   maintainers per Documentation/process/security-bugs.rst.

If a v2 is requested during review, I will include these details
directly in the commit message.

Best regards,
Haoxiang Lin

