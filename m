Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323273;
	b=ic3len/uQc3Bgj0t5KR0wR4Vt0NmaAen/s5MpC9b6VkqoGynjHjoVC2UwaFty48XBnRx
	 +XsWlyCdpQHJUjPkYolEMHzYHo6YkxNS61uwg6wvoCgoRoiUXViLUl6r3ZMeeuPWfQvr9
	 jBAowMfSD+DF77mjG0EX8eZc5Mnqa3qLRmI7tASMRd+XW+cl1GBaTCcbSsGkygb+EGN/2
	 Uu4v/YH78qF9Inc35p7wGbv4m7pTdlYKI/zNl56L59qk/Dm9tOSxNvyji2XG5s4/FF06k
	 88YYkD9JylYcGy/wV6GdbI0FWtaX0LGJZy2FozwQAfx3rOWmtq7PTNSAttP1NFWNWIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323273;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=US9O+IBvhpjDaat+Oj2KGPX2tshSjQ8vQYArAYyMKgI=;
	b=tPUQReFKYH//dr0eiK6jkH1b5V3U8gnBysH21AB6/qm7MmH8s4lsXS7o2N+GMhKu5JPG
	 pAUbD2N7s5BEq8QOiUhUJaTskXfpN11tCZodxn2Vqg43nCYo2KXeiGVErFLStve8xQhf4
	 63gTgCPepDyjhA5VYsd7F8SDx1R2qM84LNYtGqHeaovgIRu/RL74xo6mqszF7MfkQfG3w
	 CHhX08OYxWVaBHb/2jjbkl0YFSrn+xvE+ihntEgII2/Fj3b2imx1cVQ4j4Eah4/Hphh9J
	 866wGxzcyBGb+Za3PvObZWi0N2WVsmYBznkvMYZW9wPeY5niWQtp6LQKXkdp8LSp92w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WTDeVi+F;
	arc=none smtp.remote-ip=209.85.160.100
Received: from mail-oa1-f100.google.com (mail-oa1-f100.google.com [209.85.160.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E108606A32D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E108606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WTDeVi+F
Received: by mail-oa1-f100.google.com with SMTP id 586e51a60fabf-48ed0b68895so297848fac.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:27:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323272; x=1797928072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=US9O+IBvhpjDaat+Oj2KGPX2tshSjQ8vQYArAYyMKgI=;
        b=hXqbMgHPt692tIId+sWWli6I+b1itEdlIBB0O+4Ap8y41rHczbXLYgjJ85AjeGkVh5
         HKap7YKxuT8zYzo0DXPaquiTherNaTzPRAzI/PXZ7WcqRS3NrQBsUf770ZcVjPaZRk+z
         4fcq+unaCbqJVjKWqR0HGf9wvcUOFUiY8Iqc9M5KSOQvaG8IoZMeSOXMaewPgrbWZoY8
         2Zg/Rg3ELG1DBliQPcEqFutIWM1c8KyRr7wObfEkZz1CbNJQvqZaaNU3mLVkmfYonC+i
         FuK+CFXO3SJVL0gfOsS4O0ZQHmlc9NQNjMCVkwT/3mfH2xTuV7RtwSvz4l69JBj7Yhb9
         rS8Q==
X-Forwarded-Encrypted: i=1; AL+hErH8PNy4LYXZZZ9kiYdKSmooFjMiKCD6JZPF6XuiqNkHQqULXo1I67vLRTETlFXRobkK6t1S/uw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b2LEnFVolBLJLr10qdbueI65mM5fHAym1d5Pd9gR5HCItFJTE
	2OH3aXbA2f+Y68QaceNZb+Mpwv5cspKsInZT4qBDhAsU4kLdtMubUDtCzYaNE9GIXpm/uUq8NIi
	1qyKeVSkxu1i2oL3Cnosaodsn+cjKIeQU3c3igimfluq0PyZmVm2AwqBA4xdv/75IMciu+kIknO
	qu9zCcPf2HMfWbVG8yPH+CItpMhF/zTF7bX7W5Tiy/X7S2NiU7qSMpvVYCebcRNLPuybixCJh+O
	TToJHy3lv4=
X-Gm-Gg: AZFdTZfgTewcj1PYYJe0fXdT0eUIwc37t92yvQnGpcQgLCezmWiqU4vhuxKyBc4W8Bk
	5A4lfBoaLqzv9cj7VDPoeYTMRBDp/RHigHha0nG4fzMbG/VhrJGtlXijaohhNlVJuGXnmrjVdQq
	d7Nxy3LeD930lL3UAgRI3QVGxVKnLdwe6+rRrgT26ZzwwFhLz8k/KKGmOjpa7Ihub5XbmMAGGjT
	7RWGRINULPfza9FNxXyKYSxxN/ufyQlKsW0b52fb/bJM4AJyHNn6Cmk9DiwxP/5ibzCsyThBLf4
	9k5CKgOD5k0As3Vt5zKIkef5Ua7yInXFFj38eh78+ULr01keRQLUEPegRz/+eH7W5yTBooFetkl
	TWvNzlpRfi7niYPXhQXn45MSDqLyrftTcQDRJE5WF07BnyugTqutTXtkm+UOkfk+Pp0hcp5eSDt
	oNXdGcW72tXycjJwRWfQLEuFQY82nE5EaYI5qten4PAWH1oQ==
X-Received: by 2002:a05:6870:c0a:b0:46a:d6a3:8c22 with SMTP id 586e51a60fabf-50660c4ab92mr1350819fac.12.1797323272333;
        Tue, 15 Dec 2026 00:27:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-506bae10543sm32794fac.16.2026.12.15.00.27.51
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:27:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so362874b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797323271; x=1797928071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=US9O+IBvhpjDaat+Oj2KGPX2tshSjQ8vQYArAYyMKgI=;
        b=WTDeVi+FJyLBLubr2TdNOxzzJRZ1jjrC06wLp7eu3BJ80WMXvR8KnZJcxjcURLSFGE
         qfS4uIEhRj3TPljEXbHZ1d/0lAGE4DxafzwkyIs+tTAX6PevrtKdSt1E89PpbUywbaaV
         ZT0wGvu2SfK1nPUdad8WuqKjmRjIER/amRBsY=
X-Forwarded-Encrypted: i=1; AL+hErFjvq8tzc+BTR0rB5JEjGR3+lRPaOKLpzGB/nq6ok1Zbv6qZA4BdGuxey4wPOrW488nkbOcKto=@vger.kernel.org
X-Received: by 2002:a05:6a00:e18:b0:8dc:bcd5:73a5 with SMTP id d2e1a72fcca58-8ef5068b8f9mr1110827b3a.52.1797323270855;
        Tue, 15 Dec 2026 00:27:50 -0800 (PST)
X-Received: by 2002:a05:6a00:e18:b0:8dc:bcd5:73a5 with SMTP id d2e1a72fcca58-8ef5068b8f9mr1110807b3a.52.1797323270379;
        Tue, 15 Dec 2026 00:27:50 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm1249430b3a.6.2026.12.15.00.27.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:27:50 -0800 (PST)
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
To: michael.chan@broadcom.com,
	kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	Pavan Chebbi <pavan.chebbi@broadcom.com>
Subject: [PATCH net v2 0/2] bnxt_en: Bug fixes
Date: Tue, 15 Dec 2026 14:00:37 +0530
Message-ID: <20261215083039.1804054-1-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series fixes error handling in bnxt's ndo_queue_stop/start
path.  The bugs were found by code inspection while preparing RSS
re-flush support for net-next, which will follow once these fixes
are merged.  With RSS re-flush, a queue restart updates the RSS
table instead of clamping the VNIC's MRU, so traffic on the other
queues is not paused.

Patch #1 fixes bnxt_tph_update() closing the device on a failed queue
restart without RTNL held.  Patch #2 fixes queue start leaving the new
ring running when a VNIC update fails, and the core's retry then starts
the queue twice.  Patch #3 fixes MRU update failures being silently
ignored in queue stop and start.

Patches #2 and #3 were tested under traffic with injected firmware
command failures.  Patch #1 was only build tested.

An AI coding assistant was used for help in preparing the patches.

Changes in v2:
- Drop the RTNL patch. Callers such as devmem bind and io_uring zcrx
  already hold the instance lock and cannot take RTNL.
- In patch #1 (previously #2), unwind queue start instead of calling
  netif_close(), and schedule a reset only if the saved queue also
  fails to restart.
- In patch #2, (previously #3) mark the cached MRU accesses and cancel
  the DIM work again after NAPI is disabled.
- Both patches were tested on BCM575xx with injected firmware command
  failures and RX ring allocation failures, under traffic.

v1: https://lore.kernel.org/all/20261207093307.1598229-1-pavan.chebbi@broadcom.com/

Pavan Chebbi (2):
  bnxt_en: Unwind queue start instead of closing the device
  bnxt_en: Propagate MRU update errors in queue stop and start

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 140 ++++++++++++++++------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |   2 +
 2 files changed, 106 insertions(+), 36 deletions(-)

-- 
2.52.0

