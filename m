Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754845;
	b=BTKyRM7E0TF0Ys/Hho53+OdJusDmPS0SZ5UnNTmSefYYOs39ePu4bB3p7icNyv+sobnU
	 EEbruIdZR7O1GtqIpW7AYnmGda/GmFwMd0LdmyLbP/CLGWry3jrJ3+9/0VDF7mYfzQH0Z
	 1b1P8Ou13mbmNrViBBH8/GXy+wTkdiUHubJEwMoDeItLIbiXXoKYfDGNQA/GcWWWtaCAI
	 MHhTo1U8sBOlmXranTkTN80+snxui960ts+6TKVVlaNU+Au6G9j0WqctdtsRuE2ZdpN6t
	 XNQF9LiT0zBvnCxQ8secC/8e2HcGEsCO5j+NQmktGIchTMs7+r8WVyBwEM7lL0M8pLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WZedqmPCKc+rH1aZP0dcgfUr3RMYC9A0B99Ny8bFWYg=;
	b=k00q3QArtHnUdLag+Te58S4D4FdjbKsXvQcdzpfI9NYoOT8mn5uKWCho2lMGuPTKtrnV
	 ip1JnUoOLB46E3lC1TVp7yddOFoIAtd1erf8lZDyVodwo6d7ZwRruCLsupDDVTgRnyDtq
	 ACKt8LsWsDEzEDUUC5lzghEmKO2jwXem5cJ9DZkUpEh9Y1m9QSYRWUx/bD9+HX4qMUZWG
	 vdcd17QgWczuqmwIhMdJ2IYvc/Gf27tUXbI3BZ6N3kzRh4M5gP8VRwgME2IxqT2s2MwRa
	 g77kGTyFFNNZivbk4yhKmPPVHXy/aebB4APrVHc7XU3si9F7hcjhbiBCY/nVxNrL9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="BJ/WVP+Z";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801DF606A68E
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 22:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801DF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BJ/WVP+Z
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so2207362a91.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754845; x=1799359645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WZedqmPCKc+rH1aZP0dcgfUr3RMYC9A0B99Ny8bFWYg=;
        b=BJ/WVP+ZOqr3OEOORY+b3+EkRtsdo+/YILbknHooe9TVjnXeZFTb30pCulP06pMlWP
         AsR+T6+1pMLV56iElojH/lSSXP9luYkjO15+0j/mXjD0J8T36pBOPPvTuTTYw5LxpGgc
         W71AC8fAiyDhctnrW+D3yy+8Tn1PT3RtBxV+XdXUtozPZn4v16tnYmlJHup3yG/GhhAH
         lV40dS9jm0utkUH3Hdutv+GIAQbGNzUda/kh+OjqltW3/MXah1eVg4t+P18JnrHdv84v
         5G22+YuJFPRLnAwv5KvvqmTEoPXBdHLvO2e2xWK6UpYrbwLEEShC3uyOoCZypg0l28yk
         ozvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754845; x=1799359645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WZedqmPCKc+rH1aZP0dcgfUr3RMYC9A0B99Ny8bFWYg=;
        b=iViSCxmI4Lx2piFq7p1b5BJm5fNhmPutsBoh8RdpVnTkSRH6SsdbpkRtuq8oN6x6f5
         Af65ZuzoXxoIEGZ4H/v/1NLXcE2d0fAa55TropPOdORhsm6hbOdJO83s0Tyudn/o4Kxv
         MwV99UlpRUsG/KrVMzpzqnvjhtO1c9z42qllGHabW4YnMh/68O1f7VzVasvYaLPiUB70
         xO4EiVU1KX/8LzPnvqi49V0agXsPrfOYBwqKMSsZfpPmqEjKMsCmR59blrqwMoeS2AVa
         xLlrfS4XOA0FgLIAQSaiDywYc9c/haf11XyGAvzG/fzgQ2B9XMa8S6xGk1+2B16hNOKc
         1v2g==
X-Gm-Message-State: AB4q+uGZwtQgoyROlIhkmPwoXN0ILIw70D6YmUj7zw/F/wqe0jhrthRO
	EpCZ8Bt5191/Nu/RH2ZMIWEIi9HbUF9FJO9LfeaI/f8QzzWp/wxFZ06niAMoxh4zFND28tT1Lvr
	smllJLDYcVZuPXLsbuSrFbpCnZygEvQVRtg/CSoAGTtr8lixXJ7TL
X-Gm-Gg: AZFdTZctQr7A4YnUjpbZV45Czs2ZKSNZL7zYkEQmVxyR5QoDf4KuHwhtF/t+AGgbnjq
	vNyzJAGc72NTnz0+FcABujwGPFJWQOwwh/zGnwbTBTaVdLFy7EVjBUNBCH7xH9tpDkMirufifMF
	gHljsekve+SE52+mR38rjCbMyuSkDIEDq12szft3N0CUbEksvalOAyoXuUF4BU54xV9fjzIjElT
	5Tv7pxZvE0xXe2yml00yYJh8zxgrJZeMUwiBcvq1G9ehNNCug/bCsb/4hdWTCPzB32veSvJCIM1
	uayy709ZdGOkn7AeshFcS8U7geXOApVNL7SpM+Qtb4Js98JMzFT26oP278nICY68nVm0d/JX6Vb
	S1xy+QinGzS9+u27DUANZRXN1uLai3Q==
X-Received: by 2002:a17:90a:1057:b0:3bb:bc2d:9a39 with SMTP id 98e67ed59e1d1-3bbbc2d9ecamr16699386a91.5.1798754844918;
        Thu, 31 Dec 2026 14:07:24 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b0d4f4aasm27569800a91.4.2026.12.31.14.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:24 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 0FECA40115;
	Thu, 31 Dec 2026 15:07:24 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 0CEC4DC08EA; Thu, 31 Dec 2026 15:07:24 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v6 09/10] selftests: net: tls_hw_offload: run small_buf for 1000 echoes
Date: Thu, 31 Dec 2026 15:03:46 -0700
Message-ID: <20261231220634.2990932-10-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

On mlx5, 100 echoes of 512 bytes can finish before the NIC arms its RX
rule and resyncs. The test then fails with rx_tls_decrypted_packets=0
despite a successful echo.

Raise the client's echo count to 1000. On a CX9 pair the NIC decrypted
944 packets instead of 0 to 13, and runtime rose from 31 to 59 ms.
All 13 cases passed in ten consecutive runs.

Fixes: ec7b283e11e4 ("selftests: net: add TLS 1.2 hardware offload tests")
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 .../selftests/drivers/net/hw/tls_hw_offload.py    | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index 22ab9a51807c..e966aa99b6d5 100755
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
@@ -235,7 +235,8 @@ def verify_tls_counters(stats_before, stats_after, is_dut, hw_directions=()):
 
 def run_tls_test(cfg, cipher="128", tls_version="1.2",
                  buffer_size=None, random_max=None, ipver="4",
-                 record_type=None, pause=None, cap_rto=False):
+                 record_type=None, pause=None, cap_rto=False,
+                 num_iterations=None):
     """Run the TLS offload test.
 
     The DUT runs the TLS client and the remote runs the echo server.
@@ -288,6 +289,8 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
         client_parts.append(f"-r {random_max}")
     elif buffer_size:
         client_parts.append(f"-b {buffer_size}")
+    if num_iterations:
+        client_parts.append(f"-n {num_iterations}")
     if record_type:
         client_parts.append(f"-t {record_type}")
     if pause:
@@ -357,14 +360,16 @@ def test_tls_offload(cfg, cipher, tls_version, ipver):
 
 
 @ksft_variants([
-    KsftNamedVariant("small_buf", 512),
+    KsftNamedVariant("small_buf", 512, None, 1000),
     KsftNamedVariant("large_buf", 2097152),
     KsftNamedVariant("random_buf", None, 8192),
 ])
-def test_tls_offload_sizes(cfg, buffer_size=None, random_max=None):
-    """Echo-mode TLS 1.2 across a range of buffer sizes."""
+def test_tls_offload_sizes(cfg, buffer_size=None, random_max=None,
+                           num_iterations=None):
+    """Vary echo sizes, giving small_buf time for RX setup and resync."""
     run_tls_test(cfg, cipher="128", tls_version="1.2",
-                 buffer_size=buffer_size, random_max=random_max)
+                 buffer_size=buffer_size, random_max=random_max,
+                 num_iterations=num_iterations)
 
 
 @ksft_variants([
-- 
2.50.1

