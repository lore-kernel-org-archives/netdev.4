Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135625;
	b=zyAitxSEZ+YU3C41V9m8FjJqfy9ucS0JMsF2mg6zyq10FPwh8xD730TKRK7YOJGFL+OE
	 BBxMo78pH7g75hxpF4BejD5D6rDHwzwLqkFmn19i8kpcEm6lzMd80ca5xLxXTU7a8sWey
	 thhDqs9UblVVTzFeT8nLX4oac0RY5FxPZmFmOk96WqJ+WZIVxBUdKICJrwC5gHmC/uEDr
	 U+58L7knTz9F2g/vhVaf7zuOOPfcImArps/+JALiIWv0sXeKAHePcfVPv/iQjC9f/mL6d
	 A+xKrg2nLSVNhiNARfawiuuDI04LY/OIjlLwAImgaoYDcbAYwNxfd2q2wOp0i9t1f4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/U4KwoKnbNSs9KWSTG87hsvnUdSncNznVgCjk9wqPKg=;
	b=EJEXPQqgVDYZfgRJ0LxD2dmlu+8V+NHagN8Ou+dHwEAoP8nKhcTrE1+PntfEuimcLFUZ
	 FS46hDjnVmDxKLpuk8g1Gl1HJMbBEC2BnLUwY78hYgllRxpRXJ2kkd4GK1QxYV9JgxrxH
	 0aArtd0P7AS+u4bLz82L4Chjgy9MiPCjdLTyyTQJIBWffaJ3ZJIpwc/WM54piuBLNAae8
	 ODl+YukpM1z3uf3GEaA4XFs2ArNW75vTZua6JZfpGunARWGBIdKf3GnRfHi3M+gBp3jSY
	 uhZOIRlBK5zI17inmFRcXeC92IkekhvaE10uoVLgrpTtJ2kFw11uFdxlqJIHVGjYyqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFEHg+dX;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E621606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E621606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFEHg+dX
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dafa1ce6so46888266d6.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 20:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797135624; x=1797740424; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U4KwoKnbNSs9KWSTG87hsvnUdSncNznVgCjk9wqPKg=;
        b=eFEHg+dX3A0hxRefUoIP664tPvB/LncscNR/G6x+eaKnx3qhE6cQt43JotGXBPAaXg
         EB1A0xjWiHIvKoG9W/v3vQ23gr4KnAN76V466rPQnXp274Cc/hlMjlmAGRxcH3SUFrSS
         JnlrvpnABgY74sReTZm/xY4A/TpfAn7MAUDGIRxAeGwnGuVQLiDARrm3Bzy5WjfGvMXh
         S2dkUgx90fQP4g+Etg6zQ7W7uvowQjSkvVFGihvlQ/Rmcwzzm4gChUrZXBeP2mknuIbS
         SxI8jR/b1Vy15E0ri087UKTDY1TniDhhhfMZlambKl3AVqITmqRGfOHcBq3xBaRBg8dh
         na6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797135624; x=1797740424;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U4KwoKnbNSs9KWSTG87hsvnUdSncNznVgCjk9wqPKg=;
        b=DW85Cnv7vEeQIboJcw83Btu39tXOXHpSfQYm5PwalqtVMIV3/UrcLbMvYOujZfTRUs
         5jfN0n6Ore7DdYhzr6zd8pqJk3wuQ3tCA/U9Ur6GI97NFFgT5uoC+S29lSWd0cu09S1A
         CxHrL1ho2wOJiuu1g5DppV1d7m9HrT/+5M4oz9cYZSMsM5tfrpAzNNWTnSg2W1yLMXoB
         F9S4pV7lQltT3cJw/R9ijFDB3/RdBVjytMjb/oriqKiKE6mL4DClk1TfplssGxTZrt/E
         WKm6fVpEv0B+zCx585auNdk6kNSd07xIm12HzsNEC23vwBzH3pGbO2FdOzlgJJXMooH5
         abgg==
X-Forwarded-Encrypted: i=1; AL+hErHMVCexraHIjMdbNuy5Ja5P7t6C6D0Kb3kEz+Yb0jhYN9TP6vPmkbFm2YYEosPm2ryDVULe/Go=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0ZwwnZiiXwWqrvXgRADLT11rEKA40xYZynxUOi5e/z3jC4SEm
	pifpgmE0060b4oe0yaCyzms0VyFrIlkqfI9yVCECXdnFhGjW7NHYeH0D+BIDfcVAjPa55Kzqywc
	gsS6m1g37+g==
X-Received: from qvpl4.prod.google.com ([2002:ad4:4084:0:b0:924:965:1595])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4412:b0:923:c6d8:def4
 with SMTP id 6a1803df08f44-923f5e961e4mr62255106d6.50.1797135624018; Sat, 12
 Dec 2026 20:20:24 -0800 (PST)
Date: Sat, 12 Dec 2026 23:20:23 -0500
In-Reply-To: <20261204190143.633361-1-hemendranaik@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204190143.633361-1-hemendranaik@gmail.com>
Message-ID: <willemb.180e74ccff523@google.com>
Subject: Re: [PATCH net-next v11 0/4] net/sched: sch_fq_pie: add per-flow
 class statistics
From: Willem de Bruijn <willemb@google.com>
To: "Hemendra M. Naik" <hemendranaik@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us, jhs@mojatatu.com, 
	shuah@kernel.org, donald.hunter@gmail.com, ast@fiberby.net, toke@redhat.com, 
	liuhangbin@kylinos.cn, j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, vishy0777@gmail.com, tahiliani@nitk.edu.in, 
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Content-Type: text/plain; charset="utf-8"

Hemendra M. Naik wrote:
> FQ-PIE runs an independent PIE controller per flow but exposes no
> per-flow statistics. This series wires up fq_pie_class_ops to expose
> per-flow AQM state (prob, delay, deficit, avg_dq_rate) via
> 'tc -s class show', following a similar pattern as FQ-CoDel.
> 
> This patch series is accompanied by a companion iproute2 patch series that
> will be posted on net-next as well.
> 
> Both the kernel and iproute2 patches can also be found in GitHub:
> - https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
> - https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats
> 
> ---
> Changelog:
> 
> v11:
> - Addressed Sashiko review comments:
>   - Made use of WRITE_ONCE() macro on per-flow variables: deficit, qlen, backlog, vars.accu_prob
>   - Updated tc-pie-xstats doc strings in tc.yaml
>   - Updated the commit messages in patches 1/4 and 4/4
> 
> v10: https://lore.kernel.org/netdev/20261109071017.438478-1-hemendranaik@gmail.com/
> - Update Documentation/netlink/specs/tc.yaml for fq_pie
> 
> v9: https://lore.kernel.org/netdev/20260928043358.6866-1-hemendranaik@gmail.com/
> - Add a blank line between structs in commit 1/3.
> 
> v8: https://lore.kernel.org/netdev/20260922205924.32173-1-hemendranaik@gmail.com/
> - No code changes since v7.
> - Reword commit message to reflect usage of div_u64().
> 
> v7: https://lore.kernel.org/netdev/20260919060125.38063-1-hemendranaik@gmail.com/
> - No code changes since v6.
> - Rebased over the latest net-next tree and re-submitted patch.
> 
> v6: https://lore.kernel.org/netdev/20260917204225.275251-1-hemendranaik@gmail.com/
> - Address Sashiko review comments:
>   - Revert the fq_pie flows range to [1..65536]. 
>   - Also drop the accompanying selftest 83be change.
>   - Compute the per-flow delay with div_u64() on the full 64-bit
>     nanosecond value.
>   - Widen avg_dq_rate to u64 before scaling it by PSCHED_TICKS_PER_SEC.
>   - Document the 36 to 64 byte xstats growth in the patch 1 commit message.
>   - Fix selftest 83c0. The ping payload exceeded the TBF burst so no
>     packet ever reached fq_pie, and the missing -W left the run waiting
>     out ping's default timeout.
> 
> v5: https://lore.kernel.org/netdev/20260902035231.81866-1-hemendranaik@gmail.com/
> - Addressed Sashiko review comments:
>  - Omitted .tcf_block / .bind_tcf / .unbind_tcf from cl_ops (statistics
>    only being exported; filter attach to fq_pie is now disabled).
>  - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is a direct
>    struct member.
>  - Limited flows to [1..65535] so per-flow class handles fit in a 16-bit
>    TC minor.
>  - Rewrote selftest 83c0 with TBF + fq_pie, ping traffic, and
>    matchCount 1 on per-flow stats output.
>  - Updated selftest 83be for the new flows limit.
>  - Dropped the tools/include UAPI mirror changes from patch 3/3.
> 
> v4: https://lore.kernel.org/netdev/20260727164056.106203-1-hemendranaik@gmail.com/
> - Fixed unaligned commit message; moved typo fixes to another patch.
> 
> v3: https://lore.kernel.org/netdev/20260630183702.170798-1-hemendranaik@gmail.com/
> - No changes since v2.
> - Resent after the previous submission was deferred due to the
>   net-next tree closing during review.
> - Updated corresponding iproute2 patch in response to review comments;
>   kernel patches unchanged.
> 
> v2: https://lore.kernel.org/netdev/20260614125000.6058-1-hemendranaik@gmail.com/
> - Addressed ABI backward compatibility issue for tc_fq_pie_xstats.
> 
> v1: https://lore.kernel.org/netdev/20260531125314.22492-1-hemendranaik@gmail.com/
> - Initial submission
> 
> Hemendra M. Naik (4):
>   net/sched: sch_fq_pie: add per-flow statistics via class ops
>   selftests: tc-testing: add fq_pie per-flow class stats test
>   net/sched: pie: correct tc_pie_xstats field documentation
>   Documentation/netlink/specs: tc: describe fq_pie per-flow class stats
> 
>  Documentation/netlink/specs/tc.yaml           | 32 +++++++
>  include/uapi/linux/pkt_sched.h                | 21 ++++-
>  net/sched/sch_fq_pie.c                        | 88 ++++++++++++++++++-
>  .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 27 ++++++
>  4 files changed, 165 insertions(+), 3 deletions(-)
> 
> -- 
> 2.34.1
> 

Please respond to or address the sashiko Medium findings

pw-bot: cr

