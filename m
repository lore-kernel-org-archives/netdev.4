Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610264;
	b=z7xiGIHHgafWhdyJVDuE+6cKV7FPITjh3f1vU13iV42IqNrYYhMFowDIDvJ1MB2AAGb9
	 4Lh+emNcV5MWBIqmJqDh1A5DKoKN/rW57EBmQUZORFynDp3uRWLlhEGDRKGhUMOLn4Y/u
	 WBio4IsnE6Eyh878pu+nMIIm7KNmDyZXo/J4nNpFvflLKqfSoBuiPn+Gm8E7ooM1QUT5i
	 wlfj+vbM4Qfiiyzw4gZJIforwt9Px2sza53E8ArPThYIncni8ZQvjDJ5HTUpOJ4/OVzV0
	 C1KvU8Pb8lJoDeuJIFGcZN/3QG4yD0Iw2PEN6ch3v/c+VvuYYlDFo1jb4EDOHo5h2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rn5790dU4vaxlEEcFEyRSXba5cU4ZPMMDWXGDTQX2Gg=;
	b=IN8CEWcXdrkHwPdE2ugxjVIrXQyjXD+Dg1E4C+h9oxnw1GSV5JPVr7WWcm4D+AFACZAL
	 kDlxao3/qiYfY3vd+OFlERB6prdErLCQomhkS3jVkIlIU7jeJGxcbQ3H11D7WyuSl+3vL
	 gHLD0UJfTKm2+S7YMw0k/jxxOpk4aydOQEptwxDRgF+HMhrXD6hmm+jx+N5nHLZcnxPm4
	 HGE93SWf+2MASL+UBwdla5iDXR/OX3TPjoK2QpvLB02Pg5aGsrL3kPzSrLv1CODNG3j1U
	 t+/aDpWhBAMSL7vmuddavaoBSV76kFKSL36VJF3u5BtgfrRuDLsDXsc/Vwr1/3pGZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKXXX9Qx;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BCE606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKXXX9Qx
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f066274caeso16130495ad.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610263; x=1797215063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rn5790dU4vaxlEEcFEyRSXba5cU4ZPMMDWXGDTQX2Gg=;
        b=zKXXX9QxoNx+5p5nNVkRKONr0IsBWMn7THYzY+QQy1AThV1q+LBQbdKEkrXggnRsCP
         3vg8RqxASwnAVD3as3/+FagPnOcN1NngGfFJGYshFGQCSG5aArkuurvA/J+WZMZeceqM
         FOtvnrj9Yfbh2nhV8PNuwCmwhrIiw8ZpHWrgZ0d3bOvBVEqJVc/WAU7734RDlM0Ckbaf
         UCdram3/Z7iXukamtz4R6v795tTo1A2mkfiivXtEB3VgCJSl5knhDxKvS3vEY0OJmigd
         QjDPvfcE6jDJDmPJAFFmRtf7DePTRUYdKQXJgMusEpLCpNLkcPac3iaeMBJBVuqqEMt3
         DvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610263; x=1797215063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rn5790dU4vaxlEEcFEyRSXba5cU4ZPMMDWXGDTQX2Gg=;
        b=UrAiXpkngNf+gbxCVRI/VESye/rxglYiR9e6ziImZv85Ly6Bkq1+9u0938BZ3y9qk0
         TaqHTU6f1KZnAR6mHNfqr79onsvMh6AOsSMzt9MjXOIYhSKrVs2/H3DDQMdnLJLoKrP3
         cmMTk4jKHyfMv+jgLTy1DZj0Ot45aek23DmFtNCzzN8IzNvm6TlxLLAmRY7eUohZ9Qst
         KwaUt7yhg4PDm6jCVF4tHav4FcMDK6dEPlPZZfvpmR1xptYs3Vm97OxKiy0yNdtI57ce
         QS910+G8fwd/lQH/RVHcJEpF+Pl8APpMQA3OrWoM71ILfXU56HFAN5LcIHPPTePP6aqb
         jA5w==
X-Gm-Message-State: AB4q+uGFwd8ECRlWtDEebGY5gJOAmeGQSzIojUcs1lWO+TWd3r3RCozO
	OI0u7BmZw5J6SEvRn20auauxk01URucjsiEHzqhkt7/XcYy3MF+G5YcbqRQcm1tr
X-Gm-Gg: AZFdTZd3Z7FL2syYzEZCvoY3BGovufDjKjP0T4vkK+29wUq3hDs738/wdhk6vLZgws3
	pkHVOHsHDp83J50DebdSQxkxl/7J3zT/F/iPGO9lmtw64eudOKEhdLBqd1fGQBartC5Fottr9+K
	ct7Md9Dy97oD37x4aO6aPiMVc8T1Vr2UVEGtgHdnOl28GWPt0sbKF5X7TeVdhzn2CJuDIuy7kb3
	7JDGbSehQfgF4+2VwF/JZ0d6i8UlIcyrwp+dYo2P20FmBCFQ/JgS5gWtAGkm6jShEWEyC/VkbSW
	scLwhfsPcAYXM5aMsE5X8akng22fi2MU43OUUVxFScLmQkrWShYFiNsa4NXiNpCewEbyyQR+LAK
	Ldt7ExHrgKHJepO9lf7PeP8e3sVLF6Hqo7oTkbbbgWOILTXaXK+AzTeEWpBw5QhBr2npuyTcDQc
	bABzGYiWlooUcuX7RDCtYsUqhx6PF5WVLBhAqfId9YfH5zdkw6mB430PmwcZPbpPTYDZ1dLUUjL
	G3aSp8q8LNRWkgBKSmKka7RqByu3jyZ8WdGh7VjAy0NTPdw0ydEylYAofeDkdpfOdkt5nuRXbhw
	pZfXDlpiaM4R+k+9fBqMzXx17pmiNkPjdoF5Ukjg8X8TH+BEidYbYv1P
X-Received: by 2002:a17:902:f706:b0:2ef:dc42:10a9 with SMTP id d9443c01a7336-2f1b9ffd187mr88310425ad.7.1796610262696;
        Sun, 06 Dec 2026 18:24:22 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0e3sm40003505ad.33.2026.12.06.18.24.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:24:22 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v6 4/7] net: dsa: motorcomm: Reject isolated redirect targets
Date: Mon,  7 Dec 2026 10:23:53 +0800
Message-ID: <20261207022358.37700-5-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207022358.37700-1-mmyangfl@gmail.com>
References: <20261207022358.37700-1-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment, but software delivers such
frames. Either route such rules to the software, or reject offloading.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c |  9 +++++++++
 drivers/net/dsa/motorcomm/chip.h |  2 ++
 drivers/net/dsa/motorcomm/tc.c   | 34 ++++++++++++++++++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h   |  6 +++++-
 4 files changed, 48 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index b15c1b821087..0fdef7d2c11d 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1420,6 +1420,15 @@ yt921x_isolation_calc(struct yt921x_priv *priv, u16 *ports_maskp,
 		*ports_maskp = ports_mask;
 }
 
+u16 yt921x_isolation_calc_port(struct yt921x_priv *priv, int port)
+{
+	u16 isolation_masks[YT921X_PORT_NUM];
+	u16 ports_mask = BIT(port);
+
+	yt921x_isolation_calc(priv, &ports_mask, isolation_masks);
+	return isolation_masks[port];
+}
+
 static int
 yt921x_isolation_commit(struct yt921x_priv *priv, u16 ports_mask,
 			const u16 *isolation_masks)
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index 22381009db51..749fe12fa852 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -559,4 +559,6 @@ static inline u32 ethaddr_lo2_to_u32(const unsigned char *addr)
 	return (addr[4] << 8) | addr[5];
 }
 
+u16 yt921x_isolation_calc_port(struct yt921x_priv *priv, int port);
+
 #endif
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index e3f057ed580f..597a986026d5 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1041,6 +1041,8 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 	int res;
 
 	memset(action, 0, 3 * sizeof(*action));
+	ruleext->r.sw_assisting = false;
+
 	flow_action_for_each(i, act, flow_action) {
 		/* The flow action entry carries no mirred control, so there
 		 * is no way to tell whether software would continue past a
@@ -1072,6 +1074,21 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 				goto fallback;
 			}
 
+			/* Port isolation takes after REDIR judgment, but
+			 * software delivers such frames.
+			 */
+			if (yt921x_isolation_calc_port(priv, port) &
+			    BIT(to_dp->index)) {
+				if (cls->common.skip_sw) {
+					if (to_dp->index == port)
+						reason = "Redirect to self, which is not hairpinning";
+					else
+						reason = "Redirect target isolated, or not in the same bridge";
+					goto fallback;
+				}
+				ruleext->r.sw_assisting = true;
+			}
+
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_REDIR |
 				     YT921X_ACL_ACTc_FWD_REDIR_DPORTn(to_dp->index);
@@ -1135,6 +1152,7 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 				     ~YT921X_ACL_ACTc_FWD_M;
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_TRAP;
+			ruleext->r.sw_assisting = false;
 			terminal = true;
 			break;
 		}
@@ -1301,8 +1319,19 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
 	aclrule = aclblk->rules[binid];
 
 	/* Write actions */
-	res = yt921x_reg96_write(priv, YT921X_ACLn_ACT(entid),
-				 aclrule ? aclrule->action : zeros);
+	if (!aclrule || !aclrule->sw_assisting) {
+		res = yt921x_reg96_write(priv, YT921X_ACLn_ACT(entid),
+					 aclrule ? aclrule->action : zeros);
+	} else {
+		u32 action[3];
+
+		memcpy(action, aclrule->action, sizeof(action));
+		action[2] &= ~YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M &
+			     ~YT921X_ACL_ACTc_FWD_M;
+		action[2] |= YT921X_ACL_ACTc_FWD_EN | YT921X_ACL_ACTc_FWD_TRAP;
+
+		res = yt921x_reg96_write(priv, YT921X_ACLn_ACT(entid), action);
+	}
 	if (res)
 		return res;
 
@@ -1502,6 +1531,7 @@ yt921x_acl_add(struct yt921x_priv *priv,
 				      ~YT921X_ACL_ACTc_FWD_M;
 		aclrule->action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				      YT921X_ACL_ACTc_FWD_TRAP;
+		aclrule->sw_assisting = false;
 	}
 	if (meterid < YT921X_METER_NUM)
 		aclrule->action[0] |= YT921X_ACL_ACTa_METER_ID(meterid);
diff --git a/drivers/net/dsa/motorcomm/tc.h b/drivers/net/dsa/motorcomm/tc.h
index cc53f148d690..81c29a8eec5a 100644
--- a/drivers/net/dsa/motorcomm/tc.h
+++ b/drivers/net/dsa/motorcomm/tc.h
@@ -349,7 +349,11 @@ struct yt921x_acl_rule {
 	enum tc_setup_type type;
 
 	u32 action[3];
-	bool sw_assisted;
+	bool sw_assisted:1;
+	/* not a TRAP rule, but installed as trapped as some conditions are not
+	 * met
+	 */
+	bool sw_assisting:1;
 
 	u8 mask;
 	struct yt921x_acl_entry entries[YT921X_ACL_ENT_PER_BLK];
-- 
2.53.0

