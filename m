Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788066;
	b=fhoxLgqV9Gfa7ZdTDDJM446GonKBcMtc6okIORTvferonUQYMGYw4hzSGFwJadCbpn5h
	 VYXRGDTG1z4C1Lp3cTN3Gfz/vrRDaSxAOg7xz/he/cPZMIaE5ynkgIgyp2NcTkWgnluhk
	 NNYPONbowLcVDEhr1FFtAXJzYbV57OHWoMQUuvvXOPOJBAhegpIr34gu2jVCnnoUWcx/z
	 BuiGhoIJy7j9t7WsmG7N1mRvxhYLvo4OLE+a9gOu01tomxvi/pCU8fsso0fCIV2LxGpM+
	 3/XL8DQ/fsSjFFHRYz7nS+S0pKUTaexDMBznWIdeS3/wMuz4jmGFQ345tdFzCclIC8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=O1Ch9SSfte2giuoxGt6xZeRH9EkOIr14nQfQoA8Yve4=;
	b=teEeZmapSZdYH9hGMmaRy5ZYmLF8OMxNMW3Yi/8G1aD4Eq2+cA20Wt/7BLeOsZs5ze6C
	 6u8OSnxpe920CJAvPqxdW72fUHR9r1nXr6vpcIIgVwfOX7pm/Y7A9LvpptrhcjBKD5SJc
	 bx5KiknNYInz/h3J6ITSVySlvtrLlUbKxfyUEHTZ+/oUnLp9NVQ+BrH3wYwbLpJ3ZcnrR
	 NNrKanDFpgWdjVZxAyXXdoxaE+iR/LkPbcXZRTtKPcxf6Ki1p/qAcEAtEAIGgqJPcP3Sn
	 JdzrryrZiIhj7V6xIi2EtMQWrQAIUc06mOme3jaceC5HAwhhNKQ+fbv5bwrQq/8w7QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LwvbzozV;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02696606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02696606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LwvbzozV
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so57393385a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788065; x=1797392865; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O1Ch9SSfte2giuoxGt6xZeRH9EkOIr14nQfQoA8Yve4=;
        b=LwvbzozVpOTvWpWNsDcgpoX9zbPqcZHCvzh4plyIAMkY0Gu01yTbhxVvi7s8CElXiK
         LilevwesNQ9mbDie7IxXjgLtl1Lz4o4+ZAqMWEqNGFRo5d+i/Op80OEbZOMdMxkzfwst
         /lcqmiZNb0cQnEVzIPbzDv4RyEOjEfVYo9ZPVGikvN6TY95A3WDM7qtNVemzrihYdqIe
         sN2G0Sb+CdrVikzq0Izm9tEIBIpXfKV3xOubHaRWGQ2NuHGooqvJayCzCQWcsQrhmPIl
         cZSPrZPujzs7CNlxyIppXoYOsWGuOAEMuYapN2LBWXVzjQCsauF6KZwKhTPj156sf7U5
         zfaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788065; x=1797392865;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1Ch9SSfte2giuoxGt6xZeRH9EkOIr14nQfQoA8Yve4=;
        b=AOhXxsHo/aVeDT+45fTfUmfMIL6Q97WYQAlN0AftkIsmjJUoYgcryTBNGMuLhYVt45
         uDYWPKBKXwjyKEjtU8RFzqKUMAyTgkORp0U91WTKfYwOa5sNGzNDDJjraia9ZWp9eMAK
         QUaEdWDy5u/la0PiFfjHkOihPSL/m980L20CjiU4y4njGaLP5J9NTgArOY0lVpOuDjxS
         hKvlQjJcza5S8kTeN+/XgF3hdLcEx7Nut2VtkN6veIyGGjMNyqzv4qXDgNveTI6YyA7T
         BR8hZZvm16HyNQ9v4tENcM7s2+GtvRqUhw/9f/OOp04P6dR0DtyNvONWD2fGHeyE7Y81
         cDWg==
X-Forwarded-Encrypted: i=1; AL+hErFvmCeEFbSF1gD82ta8P7tRHm3HPvncvvllkPYH+3FbjtcnZ+rpo+WcOA4bmmz7lxImTbH/0gs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AinAP8q84AIlHjL1J65KtzsAJryhgHQLCWqdj7fcCFrpZvySJ
	ubfVceeHyrpegFyKjWUjRUyYeYBnxhE+rYrfWSMNMpRpprWL5sr4e5ZIIcBE1T2n/LJEzydFUnY
	Q7NGnrRoxzg==
X-Received: from qknvq9.prod.google.com ([2002:a05:620a:5589:b0:945:c8a5:4543])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:280c:b0:94a:7665:6eac
 with SMTP id af79cd13be357-94ac2e889edmr291587785a.52.1796788064726; Tue, 08
 Dec 2026 19:47:44 -0800 (PST)
Date: Tue, 08 Dec 2026 22:47:44 -0500
In-Reply-To: <20261130125658.20292-1-chia-yu.chang@nokia-bell-labs.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130125658.20292-1-chia-yu.chang@nokia-bell-labs.com>
Message-ID: <willemb.b3adf29f006d@google.com>
Subject: Re: [PATCH net-next v5 0/4] TCP Prague preparation series
From: Willem de Bruijn <willemb@google.com>
To: chia-yu.chang@nokia-bell-labs.com, emil@etsalapatis.com, 
	martin.lau@kernel.org, ast@kernel.org, kafai.wan@linux.dev, 
	bpf@vger.kernel.org, willemb@google.com, horms@kernel.org, 
	linux-kernel@vger.kernel.org, kuba@kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, davem@davemloft.net, edumazet@kernel.org, 
	kuniyu@google.com, ij@kernel.org, ncardwell@google.com, koen0607@gmail.com, 
	g.white@cablelabs.com, ingemar.s.johansson@ericsson.com, 
	mirja.kuehlewind@ericsson.com, cheshire@apple.com, rs.ietf@gmx.at, 
	Jason_Livingood@comcast.com, vidhi_goel@apple.com, Mike_Rudolph@comcast.com, 
	Jeff_Howe@comcast.com, srichard@netapp.com
Cc: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

chia-yu.chang@ wrote:
> From: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
>=20
> Hello,
>=20
> Please find v5 of the TCP Prague preparation series. TCP Prague will
> be submitted as a follow-up series.
>=20
> This series includes:
> (1) Export CE information in rate_sample through acked_sacked_ce;
> (2) Rename the ECN transmit helper to better reflect its behavior;
> (3) Add TCP_ECN_SEND_ECT_1 to allow congestion control modules to select
>     ECT(1) after ECN negotiation;
> (4) Add an MSS ceiling callback to allow congestion control modules to
>     limit tp->mss_cache.
>=20
> Changes since v4:
> - Rebased onto the latest net-next tree
> - Clarified acked_sacked_ce semantics for AccECN and RFC3168 ECN
> - Added detailed documentation for ECN transmit helpers
> - Clear TCP_ECN_SEND_ECT_1 when switching congestion control modules
> - Move mss_ceiling() handling to tcp_sync_mss()
> - Document mss_ceiling() semantics and add reference material
> - Add BPF support for mss_ceiling()
>=20
> Please refer to the changelog in individual patches for further details.
>=20
> Best regards,
> Chia-Yu
>=20
> ---
> Chia-Yu Chang (3):
>   tcp: rename ECN transmit helper function
>   tcp: add TCP_ECN_SEND_ECT_1 flag for congestion control
>   tcp: add MSS ceiling callback for congestion control
>=20
> Ilpo J=C3=A4rvinen (1):
>   tcp: export CE count in rate_sample
>=20
>  include/net/tcp.h     | 15 ++++++++++++++
>  include/net/tcp_ecn.h | 47 +++++++++++++++++++++++++++++++++++++++----
>  net/ipv4/bpf_tcp_ca.c |  7 +++++++
>  net/ipv4/tcp_cong.c   | 16 ++++++++++++---
>  net/ipv4/tcp_input.c  | 36 +++++++++++++++------------------
>  net/ipv4/tcp_output.c | 29 +++++++++++++++++++++++++-
>  6 files changed, 122 insertions(+), 28 deletions(-)
>=20
> --=20
> 2.34.1
>=20

Please respond to the medium and higher sashiko findings


