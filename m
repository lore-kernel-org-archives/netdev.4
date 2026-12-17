Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476099;
	b=3d3QcdvS7YyqSi4b0JXdbQ7TF25t+Smzbiu95I2zMJpWMJWLd/mtuURQsW1l5A60FFsk
	 A3nCmlhUwhiFjV0x/tR06z4wdm0HfdU4lvxjkugj7RlMFG+NNYhmcmzJTgt67BQShu9W9
	 Au0i3Kk/C954jbj0ZnvOQFYxK0FvhZaxqu1Ry5zW8ZxrRqpvx46wnh4d5i74mxGSnHD56
	 xeRwTxINTcFDIiK853g0e75jHMymluL4T4epd9R5ziWR1+cZKobnJibgal6cxfufw+0pF
	 Ku8KceyajKhwaaknr3dbDYKHyb1JElF/G7fft/Zil+PwnNQkOWgp37Vh1zQxd7ExgkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uYFKfqh3A2PWHp5YbxBVUWkJRU5ZiAqwRBsyUM6n4mE=;
	b=A+/2fPewed/EjjE7y2fwViCcOomBPM9wEB2b5B/qEAqgUh/i5X7+N4IJDBPsKLMu3USa
	 88OfSaCYG2CiJaWPrY8Dw2ifLFj8xobig8MAubcSHvHt1EgKiMr/LDu+gbp8+sfkdk6k7
	 IUnW2pgSVjFIBoK1KOZenVjWHIEAEeo5oodNuaIZxlM3E0UPQvGkiUggI+ZItkQWSBGYb
	 LPJ+7/VpYUvsVzJB7csUVyD/EOaKDxaH6xB/xLZUjiib1n7ooESXn+IrJCEdKLTUWdBA6
	 G3kOk4W8ul2R6PMgTN1PkXn31EjFWmsa1pEFS/Rhm5+DgbI6A8cMyMBpaNBMjfWOwdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TFWtGsmr;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48C7606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TFWtGsmr
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso48007385a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797476098; x=1798080898; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYFKfqh3A2PWHp5YbxBVUWkJRU5ZiAqwRBsyUM6n4mE=;
        b=TFWtGsmrjdpCrbplT/t0EQWrONee4kfRAYFjHuFF00x6oFlqHt98QCo+Jb1MD8aWtk
         T0sYcn3H3iKK35wJNSA4MQiXHOnJ9bVztlaTvpXRJzJV7anvdR5PO6YRlI30DEorW9Z3
         moBSURCLGYBy69gDDkcS3JUE9AzDOzc0011eE7lHObdXiP6+IDSZGomWjmZfrJzs+7Xi
         F2npC101ppqQXXufHCsJ3NSWVnreSyKxMJeiJHSy3ZASYyaiciCrEP2ZWDWKBIeOt/tG
         Uc/Kd7Hi7x04TTtYtJ3ucYksU/mZgV1PBOw+lb4vuHYujsPd1jbgOztkzPDuukeztDlJ
         TaYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476098; x=1798080898;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYFKfqh3A2PWHp5YbxBVUWkJRU5ZiAqwRBsyUM6n4mE=;
        b=2BZ1z8ROjQUMFAWt/pw+3S2uCJnDr4JwUwiSkctD5u+cjelwIwYUoxargl9x2tzK7y
         yW9J6/OS2iDRcQhRtFg/wUmkNPC7Gtpo0AEGMTCzM7C4eGYOBaO72QK2mM1RgC2liId6
         7b0tMc9A+Uq8XNRtdi4cJnQ0qLTnEaJHsCKAcTJ7F+OQeaEgBU0YxnssiWqbFVkU04xo
         BMeuQcqHV4XBRlGP09AIqfQ1G2xe5LgAr4yN/0dlz8F9w3ThwFFWD4Q22mPrbXz1IfMd
         wSNsiIzSQLyuwzmtN1ZZINOptzO4+yP1RThOzQeiOgHlfgGwxkIdFS9fFcrkwuLNvMUX
         rhhw==
X-Gm-Message-State: AB4q+uFm48R8qxIeCe6d1yeONQjV9aEtjIK9TNJAOGdbUDE8AHzSuhMk
	SDsff4X1ho7r0YWbn6fZopIg50TsSHh7p10S7tjtRmcROH0rq8BOI22L6+UGxXt8zxVk8i4Ev8h
	a2wt+L/4v7Q==
X-Received: from qkbg5.prod.google.com ([2002:a05:620a:a345:b0:94c:950b:3678])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:307:b0:947:b201:faba
 with SMTP id af79cd13be357-94f1355f8d0mr45977885a.66.1797476097574; Wed, 16
 Dec 2026 18:54:57 -0800 (PST)
Date: Wed, 16 Dec 2026 21:54:56 -0500
In-Reply-To: <20261208051402.62287-4-wangliang.w@bytedance.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208051402.62287-4-wangliang.w@bytedance.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217025457.748033-1-willemb@google.com>
Subject: Re: [PATCH net 0/2] vxlan: invalidate cached routes on learned MAC migration
From: Willem de Bruijn <willemb@google.com>
To: Wang Liang <wangliang.w@bytedance.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 08 Dec 2026 13:14:03 +0800, Wang Liang wrote:
> A learned MAC can migrate to another VTEP while its per-CPU destination
> cache retains a route to the old VTEP. When the two VTEPs require different
> underlay gateways or interfaces, the FDB shows the new destination but
> subsequent unicast traffic fails to reach it.
>
> Patch 1 resets the remote destination cache in vxlan_snoop(), matching the
> existing reset in vxlan_fdb_replace(). Patch 2 adds a network-namespace
> regression test covering IPv4 and IPv6 outer tunnels and both migration
> directions after warming caches on two CPUs.
>
> The issue was validated on the upstream base below using two-CPU x86_64
> QEMU guests with the same kernel configuration and test initramfs. No
> kernel instrumentation or delay injection was used to trigger the bug.
> The unpatched kernel passes learning, cache warming and FDB migration,
> then fails unicast delivery for both outer families. With the one-line
> fix, all 12 checks pass, including migration back to the original VTEP.
> The reproducer also fails as expected on a BSK 5.15 host kernel.
>
> Validation:
> - GCC 12.2.0 runtime kernel builds with W=1: pass, no compiler warnings.
> - Upstream unpatched regression: both outer families fail at delivery.
> - Upstream patched regression: all 12 checks pass on CPUs 0 and 1.
> - Clang 19.1.7 full allmodconfig with W=1: fails in unchanged Coda code
>   due to unused-but-set-variable warnings promoted by WERROR.
> - Clang 19.1.7 VXLAN directory under allmodconfig with W=1 and WERROR:
>   all four sources compile and the module object links without warnings.
> - Clang 19.1.7 full allyesconfig with W=1: fails in the same unchanged
>   Coda code due to unused-but-set-variable warnings promoted by WERROR.
> - Clang 19.1.7 VXLAN directory under allyesconfig with W=1 and WERROR:
>   all four sources compile and built-in.a is assembled without warnings.
> - Strict checkpatch with human sign-offs: fix clean; selftest has only the generic
>   new-file MAINTAINERS warning. Existing entries cover the new test.
> - Both email patches apply with git am and reproduce the final files.
>
> An initial GCC allmodconfig build encountered a pre-existing
> -Werror=format-truncation diagnostic in kernel/locking/lockdep_proc.c.
> That file is unchanged from the upstream base. Clang 19 allmodconfig
> also encounters pre-existing unused-but-set-variable errors in Coda.
> These files match the upstream base, and no warnings have been suppressed.
> Both Clang full configurations failed in unchanged Coda code. The
> focused VXLAN builds passed for CONFIG_VXLAN=m and CONFIG_VXLAN=y,
> retaining W=1 and CONFIG_WERROR=y. Whole-kernel build validation remains
> limited by these baseline failures; no warnings have been suppressed.
>
> AI assistance and inputs: TRAE provided LLM assistance. The input was a
> supplied proposal to invalidate the per-remote VXLAN destination cache
> on learned-MAC migration, together with the VXLAN/dst_cache
> implementation and existing networking selftests.
>
> Prompt summary for this extended session: review the proposed failure
> mechanism and the introducing commit; implement a minimal upstream fix
> and a CPU-pinned network-namespace regression test; validate unpatched
> and patched kernels on a two-CPU VM; prepare the patch series,
> descriptions, and AI-assistance disclosure.
>
> Affected content: the one-line kernel fix, the shell regression test and
> Makefile registration, both changelogs, this cover letter, and the local
> validation report and test harness. Validation used network namespaces,
> mausezahn, taskset, traffic-control ingress counters, QEMU guests,
> compiler builds, and checkpatch in validation mode. The observed
> outcomes and full-build limitations are listed above.
>
> The human Signed-off-by lines are preserved as the final trailers.
> The human submitter retains full responsibility for reviewing the
> generated content, confirming GPL-2.0-only compatibility, certifying
> the DCO, and defending the submission during review. AI assistance
> is disclosed in prose following generated-content.rst. Upstream commit
> 1e035297ffda ("docs: remove Assisted-by references") removed the
> Assisted-by trailer requirement in October 2026.
>
> wangliang.w (2):
>   vxlan: reset destination cache on MAC migration
>   selftests: net: cover learned VXLAN FDB migration
>
>  drivers/net/vxlan/vxlan_core.c                |   1 +
>  tools/testing/selftests/net/Makefile          |   1 +
>  .../selftests/net/test_vxlan_fdb_migration.sh | 280 ++++++++++++++++++
>  3 files changed, 282 insertions(+)
>  create mode 100755 tools/testing/selftests/net/test_vxlan_fdb_migration.sh
>
>
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29

This series fails the NIPA shellcheck check. Please fix the shellcheck
warnings/errors (you can verify locally with "shellcheck -x -e SC2317 -e
SC2329") and resend as v2.

  patch 2/2: https://netdev-ctrl.bots.linux.dev/logs/build/1235284/15065600/shellcheck/summary

-- 
pw-bot: cr
