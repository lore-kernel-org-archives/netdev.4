Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874085;
	b=Xsqwzf2VQGuYD1QDD8RksgbFLSOi1YMcgZ0NyemzXc43OPfyP94bW/mJCYDqU+8/aArN
	 XhCImEXrgy4gi09NjwRrX7AVMtwgeqNuBcs6GKbvfrMOEI6RVuKrlWdkTIXLnuqBiAhUe
	 DJcdjB3/JLHo3Tc+q8Y8EvHIu9EM8FdsmKjtr/p9ToVyWg5ABar1+hGqaz2kae/KP2Pw9
	 bc134oZNRIXo4MzScCWN9cKlF7vBUfSgR2YZfSH26r0S973yZ6DJE0zDeYNqrsvR+tptx
	 vBiV/4I6dI2yaAA+g5b9LPIF4MTHRXpswuEqKSTqkhJde06pHeF7F/vLR4yyTQt/Plg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874085;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bteeTqu4lIxOMIcAfLWvuo4Zdp1rz6Wd3YJTCOYHvfQ=;
	b=fzvmx6ca+S5Xet/UVRL5H0jCtZ1FalhyxWPBIHrsZYffbqu7krk1kbqNvznWFj6aTKne
	 85ckiHvWR9Ts4ffab3TcIAunItXm6Ih4T+tOt72SsCZSF1nekR790kbTp8FCkPj3jtOOF
	 Ucy75+0qpNcT/KYzSxVjyD1spHJGD+HnA8EJVohe5IniSGw/wr4fl3S+qCHAgX3mh85qE
	 2Mo3kgA7Bmm6NLU319fn1N66vn4yv1zt2ot3366BZGN9juuCzNaKCeAXyJkeybKWsOmCo
	 XG/AP186pFo/A+wvRKM70RAaYgBeXuaEb/4dd5m1mrkQGUDyjeNg3Vl4TlXFAeNAquQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1355060E1FD5
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1355060E1FD5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8dd5bc35aso23689367b3.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:28:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874084; x=1798478884;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bteeTqu4lIxOMIcAfLWvuo4Zdp1rz6Wd3YJTCOYHvfQ=;
        b=E2mF7eXK9JBwV0PhDOObZAL8TwmQiK9GjWRMEaOzDqIJzo3jW0m26MpyIvumNjeSY7
         ollKuXa5MTOyE0z3HtTYfbeu4bUaJicS3hvspGcdcOObqmsMGUgK8OSM5vdPA4ZGor9U
         jMn5dzqYgdHHlSZRiF1h4277yvE3Vb2jdxFg26eCpj4kB8oy/jzK47RTw5o+db0AG95U
         EVRYbV+DRXDdG/YJlCHOUuTpxKmtMdse/2GwFS+HsSA2JM1VfJRLxEIZFI9/YwztO5x5
         ZHkoXH6PjcFPDG8xd1wFMgfJxwToE5jxCabZiC6Hz0fCeJW9x3Jlwg2NxmgwXoVsVmJc
         65Ng==
X-Forwarded-Encrypted: i=1; AL+hErFRc+Hbhx+QcfP5kPkKaoRFzhqKX1b2XRdp8YroyeGLRSdbu0Wdut91KDPusVoBFy9iogrwNiQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIbSTx/kUutks4Pq2DTG4+/L0Wyb1m0TFrCPSM1g6Q8+07DjOC
	5uG1EIi0MT+MQFHR539WpNTaNZ57XLTyPjlpGxJYSxjnFEPhY1tQxwj7
X-Gm-Gg: AZFdTZe32oAsqR0J7U+NtzXHGxLNjtTOPVx5R2jn7SyZdfS8WdWaBTwFr15aNHGp/ZF
	MAJ88uUTZETt8RVpuqqVvjcsy3M/6WH9hQlUDHRmtUJgfnxocH1NzZM90BTcadAVrbwK6WAgXMw
	ywdUMXIitKYyKWbMShtc06/rckl+Rgddv5qkjGdTUzh+AhyyB8Vmj8TBt80416TNJPJ1SKjeQdw
	MbqASGLQpGEMXHd4zywJ84z1KIWJImc5TBnDnuzIIo6QbbGmTs7mG9Zo29s3vWJjSdHs+WHJ74q
	85KyGxvZo06AHqBSKBD/K7qoNiU03/T7NOWW69m7KUtWRN3s+J292Y9/bqtNi1jBfSAh1fYGqPX
	g11u4OtpONBR/9c7X8aV5A38/m2h8HC732STIC6mk5HuawECtYRCjFRWnTlfGYdCMzjgYxfBGW4
	ObaHVbpVn5JIb2FJPCWuuM7Kb8e7UO8cLaRvE5An1vM3TdRGeqeiHh4kQhduSv4277NcwR0TcSz
	flI2GrHNRcuf3dPmJwtqcshT0LiysJIWh18lZiXXeqnzD/G3uOuXrwtigjwul3oJn2EEQIcOUlk
	9IWFxsmHT3TiCJ9LzB1Oz6uAG3/YyZv2zXva13ya87N70aBWUD/Aeju8pLJEShwXIhNHMY58Tw/
	v9Z7HEonCsbu4QsjSzsq52hYPuyQP/4XNxxrRvhuVgs7YFS/0wDYcSX9ekX1RIVrpoUGZm+UdjJ
	P4PqrWAovm4bkYSd251pH7mivA5cAQCAKIjKYD0mnfNnIEdA==
X-Received: by 2002:a05:690c:6f8a:b0:8b9:c85:488b with SMTP id 00721157ae682-8b90c854e97mr8039677b3.47.1797874083875;
        Mon, 21 Dec 2026 09:28:03 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f67a8c76sm23873537b3.41.2026.12.21.09.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:28:03 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 21 Dec 2026 12:28:01 -0500
Subject: [PATCH net v2] e1000: always cancel the reset task in
 e1000_remove()
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-e1000-remove-reset-task-v2-1-b1acf20cf888@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3WNwQ6CMBBEf8Xs2TVtBaye/A/DobaLVBRMtzYaw
 r9b0KuX2cxmZt4ITMETw2E1QqDk2Q99Nmq9Atua/kLoXfaghKpkFiQphMBA9yFRPkwRo+EOG2W
 106XUWinI7Uegxr+W5RP0FKH+Pvl5vpKN8+Ycaz3HIbwXfpJL+Ifa/kUliRJ30lW0L6rC2fIY6
 WZMt3GUoJ6m6QM2in/51gAAAA==
X-Change-ID: 20261202-e1000-remove-reset-task-f2c8d8518822
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>, 
 Jacob Keller <jacob.e.keller@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

e1000_remove() skips cancel_work_sync() on the reset task while
__E1000_RESETTING is set. The check was needed when the cancel was in
e1000_down_and_stop(), which the reset task reaches through
e1000_down(), and it stayed when commit b4a8085ceefb ("e1000: Move
cancel_work_sync to avoid deadlock") moved the cancel after
unregister_netdev() in e1000_remove().

Every other path that sets __E1000_RESETTING runs under RTNL on the
registered netdev, so after unregister_netdev() only the reset task can
hold it. The check therefore skips the cancel while the task holds the
bit, and free_netdev() can free the adapter before the task clears it.
With __E1000_DOWN already set the task holds the bit only briefly, so
this needs the task to be preempted there.

e1000_remove() does not hold RTNL there, so cancelling the task, which
takes RTNL, cannot deadlock. e1000e also cancels its reset task
unconditionally in its remove path.

Fixes: b4a8085ceefb ("e1000: Move cancel_work_sync to avoid deadlock")
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
Sashiko pointed this out while reviewing an unrelated e1000 series:
https://lore.kernel.org/r/sashiko-outbox-245054@kernel.org
I know of no field reports, and I could only hit the window with the
test hooks below.

Tested on a CE5300 board with KASAN and lockdep, using test-only hooks
that queue the reset task in e1000_remove() and hold __E1000_RESETTING
in it for a second. Without this patch KASAN reports a slab
use-after-free in e1000_reinit_locked() from the reset task, with the
netdev freed by e1000_remove(). With it, e1000_remove() waits for the
task, and unbind and rebind work with no reports.
---
Changes in v2:
- Target net instead of iwl-net, and add Tony's Acked-by (Tony)
- Rebase onto net
- Link to v1: https://patch.msgid.link/20261203-e1000-remove-reset-task-v1-1-71d6e9464dc5@telaak.dev
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index d7e279b739b8d..3652732ae78aa 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1262,9 +1262,7 @@ static void e1000_remove(struct pci_dev *pdev)
 
 	unregister_netdev(netdev);
 
-	/* Only kill reset task if adapter is not resetting */
-	if (!test_bit(__E1000_RESETTING, &adapter->flags))
-		cancel_work_sync(&adapter->reset_task);
+	cancel_work_sync(&adapter->reset_task);
 
 	e1000_phy_hw_reset(hw);
 

---
base-commit: 8092f60a2062c617212ef365fc78259a89286a02
change-id: 20261202-e1000-remove-reset-task-f2c8d8518822

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

