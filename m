Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822518;
	b=Mh4DGLTLubo4isaHrq3QsbX52+L4zrxEMR0vDZYFL3cG7v1ncJxTXPKOFDQHoA54dV9D
	 ClbvTrIWZw6VeEyTrCLh2jUL7nCUBAFQjWURbMv0knlxj6HT14U6wD7kjArgNqDIQByp0
	 d98ODHeY1QzETXjBOBsJgoCPAvnoQ9YecUSixraDX+LlYkhib9gsZJ+jvZNR1J8eQOF5B
	 XW0LxJo/6if3ehDD32r3G7vwKdRwaVRvUFfgKw5j4dW5OEK8Q6IHe9eMiIQFd1DF5eEWg
	 1bsIixtC3xPBTjQN58BpOmA+2uZ480WWSIhMnjgJRpSYb/2G8tJ/Zqd4OmdbxgvHyLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QRe6oHiiFCxgp8l93+aSNa7CPoPdonpxbRiR/h+uyvg=;
	b=2USCrI4kKmJDvu3E/CG+jSNKYAQeHnHO0SiswhIcdO5ldJbWJVR70Cbwm7fhM+U3W702
	 xqCVe86ZOqRVMn5FZZ3f2JpkvNfC7XMp6H4nV5ZTZSng6YMED1ZgxXT6MqavjNVN8//In
	 fQ1ycOLNCaiQYtNI1VUMeYgHBdip5DkLXTCb/F8dk/zgDItJ+Iz1dOxRHp7QpHnnzOWh5
	 XrwoEZ13Oo1cb+QGwA6xczUV0JAhu9z6+cLHxt2Yihq1o7FNb1JRvca5enSte/glwr5CB
	 PxdVuMjp00ar84ySL9TQc4jVAoPj8wLJLRiJRM2wjiv+HErfMOJ77B+HbuunI4iI0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7IZxZrd;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEB2606A339
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEB2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7IZxZrd
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b903d98bf6so3070907b3.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822517; x=1798427317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRe6oHiiFCxgp8l93+aSNa7CPoPdonpxbRiR/h+uyvg=;
        b=M7IZxZrd7nZ/jAQ5SiZx+gV8XZoc6R3z254zALT/HcN1JCGHXVOG6CQX5HtHzm2gxl
         8VnFRsc1EdJUPFiDHMf4reK531xlWnKfWV4N/XkMn1naahmH/d3cuZymrR+mO+ul+mBw
         IQ1teEnvv2G7wTwgnNAVzV/dTei3x5m+afV5HNMQHSagwiDg11/HSt2qUPojh5eB0oxU
         gT6SL6ZbyVlNNNcNPHYJao/Iq4h1Kq/N4JTzjzNlyxb9uonqytWY28qPs3HND8kibFLP
         BKCd4F9yG7qx0VHwjFbEM1BlqdTcYybWtZstNpDdbGl47Cv/uDGKmplLW0Q0rt+H5TCc
         l2Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822517; x=1798427317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRe6oHiiFCxgp8l93+aSNa7CPoPdonpxbRiR/h+uyvg=;
        b=y4ki/kP+d9DUSpCcUtJa4UDmOZljc1jBFrf1acH44y4QbzU/Bb6kJHpd33xWLxgsV9
         O76AK97ZAG4vAI7nSXuW6v0ZVlcDvM/7eimgbF4qmEWZFnAbWyy26TkvM0nSgGn8f/Od
         TW50jdFFzLhVQW7kaPRlL7JqFYq0igvgdXFkrGCl254u2YxrRWstjcDiQhmRrlfmC+r4
         U3tFw6yiQe/dkwd8iqLjkf38X8HCv6GkaLmOoAMrUzZ9E3PGHztbz3S7iQiSpnuXRIdR
         BnqawjdJtu5CE0iJQqJBRwfoSjMaIpzO8lBbvBU+QSOcDEMiUHXVJ/Zt+gocide9839g
         F3Vw==
X-Forwarded-Encrypted: i=1; AL+hErF3wnSyCGbYi19igrGlmDh/g6yKjd7wggadiSPzYoXUM7VNSVHDbWZttW/T/2pFqXKi5+XqN1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsB/oYIJS+qam6s7l6U+/YcNf7c1FoN/EFBc+gYabvGMcb/sMY
	78j+LaBjooisTK5SC9rQB0UxhdZemHPM1OKTmoHU400Hjkq0eLY9aZbETKibqg92
X-Gm-Gg: AZFdTZeOZs/FAOCD7Q6BbzMRLeNDtWRLEoIcPeG33LoWNGGEht/jGYtJtp6G4S/yJKv
	xp2gn1IGIAmTQ9N0gvPmhRxamt4ESexP2oadBmQJz+avJTdx4dgdGRtkQhQkeiXbKNLwHZOLyHT
	QuccHsQRAH0Xupj0J68vHDBjI835uhgKHvO4KVWTdP9LvJsx1OYp7G8INsV7O2MtrOqz9hSsHj5
	m/pgg4xMUrXdPUjFSmJY4iQXrkMdBHEAgZ4RftuhD+K8uNHGWQ/OGUq1XYxCtUqvEVEDnjXTXOd
	BZKLsAQd75sSiainpatbvG32cUhdoNDbm87Kz6AiVL7TKcLP5nQ26TW54OpihsKU1tBK3DfRVb8
	09HTbPRQht7ad7tpR1OUfRSASkUU1+FPTKdNWqky3rWMYdHUgtIA09aMD5w0pzYRBWfgrGMdLb5
	pfAdUA+8kbkiufA4jTk+qaqD55zwgE0zlBr/C96HQV0aX9x8r6ZrfGTIljzCA/3EQUqI7UxObWp
	d029JqKxhfpRlbteQc+rEd5uBTtBBggWKkHQUEw8bhFYTrTsTcSY6v1OxYyQkWYLYjBFQ+twV6+
	Rebp6iRI1oqt4UBtiE189y9323tPN7j3tP8q3KuRhnyWa74KcfXU6zIXZ3Ap0k3rFClwysHCIwo
	5aUnxBg==
X-Received: by 2002:a05:690c:800e:10b0:8b4:e17f:f801 with SMTP id 00721157ae682-8b8e327b128mr12018827b3.9.1797822516776;
        Sun, 20 Dec 2026 19:08:36 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:36 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
	Przemyslaw Patynowski <przemyslawx.patynowski@intel.com>,
	Avinash Dayanand <avinash.dayanand@intel.com>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	Mitch Williams <mitch.a.williams@intel.com>
Subject: [PATCH iwl-net 0/5] i40e: fixes for five failure paths
Date: Mon, 21 Dec 2026 03:08:30 +0000
Message-ID: <20261221030835.2626358-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Five small, independent fixes for i40e. Each one is in a failure path: a
firmware command or a setup step fails. In patches 1, 2, 3 and 5 the
driver is then left with state that does not match what happened. In
patch 4 the VF is told that the failed delete succeeded.

 - Patch 1: when Suspend Port Tx fails during a DCB reconfiguration, the
   port suspended bit stays set, also across the PF reset that the
   failure requests, and until that reset the DCB flag keeps the value
   of the rejected configuration.
 - Patch 2: when macvlan offload setup fails part of the way, the rings
   keep pointers to the channels that the error path frees.
 - Patch 3: when a rejected SCTPv6 Flow Director filter is removed, the
   UDPv6 counter is decremented instead of the SCTPv6 one.
 - Patch 4: when the delete of a VF cloud filter fails, the VF is told
   that it succeeded.
 - Patch 5: when the firmware update for VF spoof checking fails, the
   cached setting has already been changed.

Testing performed:

  - KUnit run of the driver's own functions in an x86_64 QEMU guest with
    KASAN on net 3a45af2378af, the firmware replaced by a stub (patch 3:
    a table-full status given to the Rx handler): each case fails
    without the series and passes with it, a control per patch on both;
  - W=1 build of the i40e directory at every commit;
  - whole-kernel W=1 allmodconfig and allyesconfig builds at the base
    and the tip, no new warnings;
  - checkpatch --strict.

Nothing was run on hardware or with real firmware.

The patches do not depend on each other. They are based on net
(base-commit below) and also apply, with line offsets only, to dev-queue
of tnguy/net-queue.git at 38c446a95ced.

These findings were researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the series and
take responsibility for it.

James Widner (5):
  i40e: restore DCB state when port Tx suspend fails
  i40e: clear ring channel pointers when macvlan setup fails
  i40e: fix SCTPv6 counter when a rejected FDIR filter is removed
  i40e: report VF cloud filter delete failure to the VF
  i40e: update the cached VF spoofchk setting only on success

 drivers/net/ethernet/intel/i40e/i40e_main.c   | 19 ++++++++++++-------
 .../ethernet/intel/i40e/i40e_virtchnl_pf.c    | 13 +++++++------
 2 files changed, 19 insertions(+), 13 deletions(-)


base-commit: 9287b6bb221d039c444faf4176187fcbf09e8bf8
-- 
2.43.0

