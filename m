Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822521;
	b=RUNX2OEZsDj/8KWxNRP5XmK1uYe7zQiyJ2pNRa669bbk2tNR4b2JepfeAAJBlCmT2Pbg
	 4zhXqoG04PgQXoiibkooUqfZxBhmAyfdLT6RX9Envs9bdQSttHOAhtZIUtOcnN3sO5hra
	 A45Ycrz3xqFyx2tunDRTnZweecSjwkj65PAg3IcBG0MU1UGY/xLaabC4QH7XPfabK4Vho
	 lsMZcASzb1FBKb+l4pFp8/HCLuX2KT5YSmi6IvetR3USExWECdISYowWVsvEQCOEelxqY
	 Re1cKU6ILLSGdVM25dz8oJypXKQcWqenn93w+Q44sxJlVw1w2E9kTv89Gs+7o3Pnc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hc+nV8khEK39ZmDEE61yYdFSsBHJMsxQe3PNKqzCQ68=;
	b=xBCVrYuzuquDrP/VZPwXROJ6jhHntp7LlPXdBbDVPaT8xkO/zICjXN4zQEPONYrnEhU9
	 vW0Tf7g7/vcWQjSpkJjIsFUuGvgKvwrYF0d97OQ8ajOuMvdlkSB6nE6E4yPGNYWKKLNqL
	 KugIlx+97M1JFKiUm6a4icbWWMwGkEBqKgHzy27rKdjnH1GhZrmjDGEjJ2PHf/p2Eiow/
	 kESHlIf4sPfyvnEUQqz+KXMiAyz44z9HUOYro9qUYo2bqBW+YEReS5fKqruyGpFpk7c5p
	 J7FBkxfdQdJh5pHuUT9QgRyCZ2dnztZuLJbJOz+AaWEOxzeWwJ5QwJLX1K383AorJpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mU1yr4JC;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53DF606A6A3
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53DF606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mU1yr4JC
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b8fbef93d8so4094467b3.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822520; x=1798427320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hc+nV8khEK39ZmDEE61yYdFSsBHJMsxQe3PNKqzCQ68=;
        b=mU1yr4JC7wooWgeQfk3QD0g/3mItxpU+aLSUge63Wf3x65Kc/JyiJNz/KGbi1Git6m
         CmVgzr2ORw+uzMGQfbnkUPf2/lXUKpcsqda3EA1cH2Oe2ICW6ZTPZ2jpCbLJtV2+RZAM
         0d9qtMsIQgfJ1M5k0Dp4q4ZCgrMtYN9D9QwKaQ4suMz/NT6YtGG2GyWZw5rG33FnpoNn
         I49kUYXwe6TgzE2BxtURYcekm5xnWbqPJy9ytL53Gcijt/zSA0IML6Bu74ImCx7ErGjw
         kYPcjpPDBR8n0HOxYbRKrLBfkoKTmhzLRaYm13Z+BS6+yKaf5E2oMaDoHQtaRRg6/zla
         DX/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822520; x=1798427320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hc+nV8khEK39ZmDEE61yYdFSsBHJMsxQe3PNKqzCQ68=;
        b=ocxRsEblE4AP1id6KmX+s2iNo3G7mEuquDNgGUIdiH2eQ5G42jUcb5zvOidgbpjvFB
         U11kS/6owcDGkekAfeusvU8WThEcxoIhORhw+kJ3OA2kFcR0HwU+j5Ha+1pGLCq8iJRZ
         hlcBRKi9zncvVa+frIFKb+o5DZggHFrWvLRzvaT1nsfjiJw3hWIUcx4bVdBYE+rw4rD8
         AZ1rjX+T4/1mdZsiSTkrY8+iRKS7juk4JZ6J/KyH2nUTaKCpOSkN9hw9qFpVyZCVTuYf
         dwmd10PylCtLI5BtG8dfqn4VPQMOwZIY7jHUMaEzVIoU07kAISaT4AiAoXugfOLfLzOH
         6B4Q==
X-Forwarded-Encrypted: i=1; AL+hErEpjGle0s3x8FamLtd/4SxTTRLG111kJeGgpkbvwRz+WQBrlvdhLdVcFwqsefCEarqybfPVSWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU2m0q+QXj9a7NSvO0gXSY/Vs7imn9qGgPh3h9zM/2eJSEmbEs
	JT965qylZbemVp1Lmjb0/ZFiGGdQSA+IcPGmWbOaO3c/94h76G3riv3d
X-Gm-Gg: AZFdTZfdXD4MzCNmry6pEbeD9ghiqm/we18RDw1XGzg/VoJ1QIXySTMQwI4brdInFND
	sF/2nwFwDKYgPAlW9MzvBmFUYyG8U35PLKNO52oBRWCNkXmyAjIIuBCPQrbZ/u1iW+c2vKzgcft
	854J0c5v7NzxaG+aXE8Clyrl8S224L2acaNDQK3uyndxMq4QPzhFD5Ocs3jBzikceyyzbAf7Ztj
	ORNiix5YnLDjVIjaMj1u12MMkgLkXWeLz6o6V4bdTWJSmwFWTJIJFF2i/6IQmMPPwysoPd99fjr
	9RluXPrLrNrZ+CSxh60o/UgF7vGmzJi8J1qM6s1OeEVU5MnKb3IimSYB1aTVj8HOiDeqShfdq73
	bxEhvYUoClK7N3nadV6P0jz2LU+VIEjli+jnB6gX0Ui4BbRwCqPvOZ9T5VhdmyKRjR6Q6rrwbgK
	WIfnsHdcDZLcgtWkgQ0XxME2UTX6HFuOYh26AfS+O4df+Iv50M6rxvU+z6b+ZGDcOolo6DS4bvJ
	x8ZXajFEpPfF7xyNBxUnYNhBXeIOju7jcpL12wk7Py0uz4nO13yNPx2iJUALnbUySTzW7GAot9S
	WMaYzIftEw4TBkqzJf5eodNgN/g/IMxg5i8lekHIeTNQ0LuGNn0S3CD8/PF4qzfEz1tiaRvtbhK
	6tUfF0g==
X-Received: by 2002:a05:690c:a618:b0:8b3:500a:99e4 with SMTP id 00721157ae682-8b8e4d9a2afmr13788867b3.16.1797822519899;
        Sun, 20 Dec 2026 19:08:39 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:39 -0800 (PST)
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
Subject: [PATCH iwl-net 2/5] i40e: clear ring channel pointers when macvlan setup fails
Date: Mon, 21 Dec 2026 03:08:32 +0000
Message-ID: <20261221030835.2626358-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030835.2626358-1-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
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

When the first macvlan with L2 forwarding offload is added,
i40e_setup_macvlans() sets up a pool of channels and stores each one in
the ->ch pointer of its Tx and Rx rings. If a later channel cannot be
set up, i40e_free_macvlan_channels() frees every channel created so far
but resets the ring pointers only for channels with a macvlan bound.
None is bound yet, as i40e_fwd_add() binds one only after the setup
succeeded, so all those rings keep a pointer to a freed channel.

The next time one of these Tx rings is configured, for instance when the
interface is brought up again, i40e_configure_tx_ring() reads the queue
set handle, the channel type and, for a VMDQ2 channel, the VSI number
from freed memory.

Reset the ring pointers of every channel before it is freed.

Tested on net with a KUnit run of i40e_setup_macvlans() in a QEMU guest
with KASAN, the firmware replaced by a stub that fails the second
channel: without this patch the rings of the first channel still point
at it after it is freed, and KASAN reports a read through them by the
test; with it they are cleared. The kernel's own read in
i40e_configure_tx_ring() was not observed. Not tested on hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 1d8d80b4e4ff ("i40e: Add macvlan support on i40e")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
The failed setup also leaves the main VSI stopped, because
i40e_fwd_add() returns before i40e_unquiesce_vsi(); this patch does not
change that.

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index 4c092c6f4..809ba504b 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -7799,8 +7799,8 @@ static void i40e_free_macvlan_channels(struct i40e_vsi *vsi)
 	list_for_each_entry_safe(ch, ch_tmp, &vsi->macvlan_list, list) {
 		struct i40e_vsi *parent_vsi;
 
+		i40e_reset_ch_rings(vsi, ch);
 		if (i40e_is_channel_macvlan(ch)) {
-			i40e_reset_ch_rings(vsi, ch);
 			clear_bit(ch->fwd->bit_no, vsi->fwd_bitmask);
 			netdev_unbind_sb_channel(vsi->netdev, ch->fwd->netdev);
 			netdev_set_sb_channel(ch->fwd->netdev, 0);
-- 
2.43.0

