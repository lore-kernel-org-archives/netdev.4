Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788723;
	b=LZ5fYmyI1aq5bp4CVQDDQ4tfT4VOxF+r2k4UzVdmULlUy0iJ0mfofTH5EnC71UBBdoQt
	 ECS0SQUs/d9xlQeN9tuv3636haC67lRBTvA9hRWa60lRumXvzS9BxG4si7UaFPkzHAYsw
	 Tu5O1bIYDsvd5McRGzYXc7mYqLcKeBFAF4NQSkkHcWqyVmR5/I256OJXdc7KWQ+8Kauap
	 M3SgxU03XJaNh6NUH752C7tznCRZ3o0VgXNRuOe/b3FuroY89Ml/uJ37VyyhIxEMFm+IG
	 mV+kKn80BoHXdtCidwAOuzBwSeCZvtaaSnCsa3idHXtuikIBpJRMghj/Wljl+Edr70Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788723;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 Date:X-OQ-MSGID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UgSKHWkzrvZXOBoNAOxNnoPzJFMquL/TH0ns64KC0Cw=;
	b=pyQNx+G9W6rdYi/yXJfIk/uc6XSYpiIfb0JHCk45W/f6AApG83BkvQdHwqr2j8hwTFws
	 /Mv6BP18Dzl52lhvbw2y7565gtOq0ylYnlwGLd/yRqj9i/5FWsznxII5A34VZpfG+2Mgk
	 BvJ8ag9wwq0OQwORkXDrUpLG+jGuM4GSmmptXTckAOyFmxCKYH3bayeNoYQiNwsrGv8Sl
	 a6NkBZEEKOqKHqTNITkM6B0+mDNOYtjK//jFNfGIXQxsUmlbV3vLtamaiQ3fDQpZe4dhV
	 RxW/bt7pDEfaTpCu4mUrkqGKnV1VUvNVw8BsYxe7dItKmPjvoeeS6Mgua74txnZ4a0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="E3/LptEi";
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EF3606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 07:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68EF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=E3/LptEi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798788719; bh=UgSKHWkzrvZXOBoNAOxNnoPzJFMquL/TH0ns64KC0Cw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=E3/LptEiFNGnz7vCV0yFPIluDpqQtxq66rFkETP35rxOz6xP5nTPxU1R+Cw/bhW2O
	 GtP+upHms5guqjuUVaa9MQHhkU72LQjiDGLR6uGGbGW4oVJzRbOKd7Nif4R0V/e/ug
	 XO3im8XaRnc7a+A5hPOTWYJwyr1oT9kbb8rkHS2Q=
Received: from martis.localdomain ([1.71.187.85])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 7F00ECEF; Fri, 01 Jan 2027 15:31:48 +0800
X-QQ-mid: xmsmtpt1798788708tybpbbbps
Message-ID: <tencent_B9D65F9FED5AE945BC6BF2C562928721E606@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznVYVEDljgYWQCK60FcAAVlaSeJpCAQYKIetaytqt6s6xowh4jZv
	 Dfb2r1e3XfSJueWVfRV254As1zosQ7zT40qGM5Grpg7dDnIUqBGjbqS9fDLIW2l7AiWh+6/YTcxV
	 h1BwIR6vDBbFQJuEJ8/FAic1fBrRg+B9GTzvl0LdaPPk2yHtvfORxymvz0aVoeFq9O92APAT8qCP
	 aPcsGsQyRE7adEXBKEBAJfEvviq8nV3HvL6zm6yK+qZyugHC4BsxvBZxxE0lQfR0B0aRHC7jw0Tc
	 I88nUwiQDDsz9JwzadHMfSXfh/9fGlgr+3DG9pyKzGbfJzNTP8SMvrilWsT8uxgg/4Bn9LZru0Uz
	 ZYnowLr+J0cCk/kOvQAmRTsUiwEVd/GF4fOwcjj15XcIisl06kHon5upx+RD1j5Z31XJojnwFJQs
	 z6hPNUiKjAVP2NsSEElAe1QLE/jTEmod4fvm0bACwRNl335b0LEUvhwj2iiyRAc5bww2jiu7WiP+
	 W2ieqZBYLZ6wwKCdRYuJIFDkyDR1DO9U5ZoXQnxoncrXbBeicTTF98hN7JY7sQrXkxaP69WXjy5g
	 ZXsU2q/d5pgWcR9bm4ixDMfmbJf4uLbIjuGYQZ/zd1FfT/fKLu/oCaMYm641mOAckgRPzS//m2Bl
	 K6NC9wpX56DpABtU0Zp4gAElz4EQZpyXizgKUv0Y+OMcWXFOE5o/4vNcpwj9rh39sSAYD8Pa2t4U
	 QNHpoVXEtRnKXbqTv3SU6qDKWQvbOufXWbxGhIAZNs0WPYTfhu3UGCIuV7nwNP3kXJ7QPKxpWLua
	 SCiibtj5SjAfYQZGH/bwEoXSY4ODAguk16DLLgLc1ZyIZJjqATzP6wdHoFaPkhGSIKLH/FplLLxN
	 UjORvvu9/qqy0HeyZz62WvPFSILj1NBirYTQms7GRZvRMS4aWHhEw0caZz8D7F+j7fEcSMcPSbkO
	 oiE5Rxarb4QjO3eSOHaDethcDGtOZ9iWIB20+m7Qi+0TlEq/YgidF8tgkOJFSCh8IrMZN8px2/tf
	 AR9UAb0looCLZFhzA5sNUqZefLt5ajPXklfjsdCXlcuS1UvLrB+YjS7+lAqXax6Pu9RSv0AB+Si7
	 27z7Ul1F7nk5sD1ieuwGoKaTAyfg==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Haoxiang Lin <1328216639@qq.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Tom Herbert <tom@herbertland.com>
Subject: Re: [PATCH net] ip6_tunnel: validate inner protocol before copying DSCP
In-Reply-To: <179873514298.2435140.5562577211376246373@kernel.org>
References: <tencent_EDDB8B52D7789EE4DFC50F8F36CCEDBF6107@qq.com> <179873514298.2435140.5562577211376246373@kernel.org>
Date: Fri, 01 Jan 2027 02:31:47 -0500
X-OQ-MSGID: <179878870723.26780.14745809157400194674@qq.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Thank you for the review. I agree with the findings and have prepared a
v2 that addresses them.

> [Severity: High]
> Does skb_protocol(skb, true) return the real inner protocol here when an
> ip6gretap or ip6erspan device receives a VLAN-tagged inner frame?

You are right. For VLAN-tagged inner frames on ARPHRD_ETHER tunnel
devices, eth_type_trans() has pulled the inner Ethernet header while
skb->mac_len still describes the outer frame, so the VLAN walk starts at
the wrong offset. Both the protocol returned by skb_protocol(skb, true)
and the network header position set by skb_vlan_inet_prepare() are
unreliable in that case, so the claim in the v1 commit message did not
hold for tagged frames.

In v2 the DSCP copy no longer uses skb_protocol(skb, true). It uses
skb->protocol, which is the inner EtherType stored by eth_type_trans()
(or the tunnel protocol for L3 tunnels), and skips the copy entirely
when skb->protocol is a VLAN EtherType (ETH_P_8021Q or ETH_P_8021AD).
Tagged inner frames are therefore left unchanged rather than modified
at a wrong offset. Making "dscp inherit" and ECN decapsulation work
correctly for tagged inner frames would require fixing the mac_len
mismatch itself, which predates this patch; I would prefer to handle
that separately.

> [Severity: Medium]
> Will IP6_TNL_F_RCV_DSCP_COPY now be silently ignored for untagged inner
> IPv4 packets on ip6gretap and ip6erspan devices?

Yes, that was a regression in v1 for valid inner IPv4 traffic. In v2
both decapsulate helpers call a common function that switches on
skb->protocol and calls ipv4_change_dsfield() for ETH_P_IP or
ipv6_copy_dscp() for ETH_P_IPV6, similar to IP6_ECN_decapsulate().
Untagged inner IPv4 on ip6gretap and ip6erspan therefore gets the outer
DSCP copied into the IPv4 TOS field, with the checksum updated by
ipv4_change_dsfield().

> [Severity: Low]
> This isn't a bug in the code, but could the commit message also mention
> the effect on valid inner IPv4 packets?

Done. The v2 commit message describes the old behaviour for inner IPv4
on ip6gretap/ip6erspan and the change in v2, as well as the VLAN-tagged
case. As requested earlier by netdev-bot, it also states how the issue
was found and that it was triggered at runtime.

The pre-existing issues you listed are outside the scope of this fix
and are left for possible follow-up patches:
 - the lockless read of t->parms.flags vs. ip6gre_changelink() /
   ip6erspan_changelink();
 - writing the inner header in place on a cloned skb without
   skb_ensure_writable();
 - skb->csum not being adjusted by the ipv6_copy_dscp() path when
   skb->ip_summed is CHECKSUM_COMPLETE.

v2 will also Cc Tom Herbert, who was missing from v1.

Thanks,
Haoxiang Lin

pw-bot: cr

