Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986894;
	b=DgvsBekU89H71M62ymvXwUzFNfRqKFUy1s+Kr5wGQbJBwXVmQ+V+lGysgS7G0aIOWWol
	 PODFfGvhHboS+1Ze7jV09w90xJeneKn6qx8vJTE7LgACRM+I89GBQZxjrjDMAsCvb0rsN
	 oMN41yDYqVlqvbBUPGEyDapUAtOKZnYuq63ZeSwWUTHQW/RTgYgQkfF13HoWDpH50mV6I
	 nUb9ItpUV2Vt8ZGF1NZyuCVxNX7PDTMQ0ihzI5ij00+tOESM5Zy3lK4oLZdlDq81HRiUZ
	 vRD+2mVZx361c/xBPPJaSbugRvcPgyzdcnP2BZwdMVPM/HFYWwGzbS1AYbFk4e8avdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986894;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZWPYbdsGLrfXzObIj3paOMmA/dGwRU9AfAEUBrZs5eA=;
	b=SSqondQDTDs4WRDHjFfqduTBxUbjs3XdA/x7Jxk+qxQGFZarI8nMB5PukykiwWV/l8E/
	 pFO6rf+pAj3ti4SSVQyOSjCrk5ntvO8PRVfnqykPRSL9sQ1RQrXyUAx/7dDHr1IqUzI9n
	 dgjH/1RU2ixNA+Q3O3oD9PPVkDOaeRw+Wk16tJxCM2yidyejGf0R8EAuOXWeevGGnKVtK
	 PfEebFC/V12c9n1OV1dUrwEeUpfDd/8ZaLovhCcCrZw9TkQdUVYBQcNxwhzEL8TNf47Zi
	 Oupwcnqab/MEPowPvXFVvtqaR6nVjY+Z1HNrO6IdiDMTjJ9av1ZvPUnVtd64h/fh9DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZoNoICA8;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5979606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5979606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZoNoICA8
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b10d24345dso7113897b3.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:01:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986892; x=1797591692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZWPYbdsGLrfXzObIj3paOMmA/dGwRU9AfAEUBrZs5eA=;
        b=V4G//9G7Oje24sUBkePfcKYjJRIl6aoOQcVY7bbQ0Q/+GGc6dQD2bDAG4sqxLxQYz6
         nDfjvlKkxRi+ADyusetLW8Q2FiINEpNPeFKu+7YxwmsqjJCvXfoBEx7+7iLGqPIxDdZJ
         dgOk1VL+5o+WlpkdsfyW3MyxmxsY2AILape3kTtm2/D9VK6+2ZS+Bb2uza1+z+IfjMVR
         1zf2j+utkitt44Hjo9TXKVlm4x11eXxqa4Oxfx9Ickp2PVzfWWKn99tE3XwGv0sdtPgT
         i0rETCzdICFTWS0NgZo3I4cYECicjKb5n0VFWlvAUeuC7Xya7/IYUiIa83NapIR51Ivu
         yuig==
X-Gm-Message-State: APuU4Z+wn79lJc4/rks8PWQPDXzqrugVsFMcbYtY0O/YZpQu+c7BrbHV
	0io6lAHmA3TgPeX1G+M7bPh3LxFJyLd/MnclkmgwzxQym+XKW4AZBPFFE3b4MObI/iAC/S+Xs0P
	/S7GF4Wg2iweSVTR6oZ/K7/dj+7dnodi99VpTtSEacodaZclzmOHz74n0Fyw8eF/LuTWE4fFpQx
	4trE14cRhb6I17J+kfjbGBc5xF5xPX29gpL8IA/b4KO0xfHE2iX8WYsz7m6VVayioJMB2f0WkLc
	+uyaJVrRQTdVXOB6S/3lA==
X-Gm-Gg: AZFdTZdhJTqLvCxeMIOLgcPc94DrHIbwjcAjAqrXd+Sx93D0e9P2g8qAnoOJ7vwp4Rt
	Z7JdlJXloIowjUa99jekBmOFazG9YXwtgIQf9RFLQ0a6xUkU5S17/OiMZ3zoBqX7UWCstnXKvV/
	TDk9gXwW4zR7vxtsZBuuy5x8sHjSDSK9Eb9Zte/wfqZslSTHQ1n2mYUMWJRdXi2psHrqfM0XnMR
	AHCORfFkmfqmxjZ2669TpCaZHs9FSlRWEgTfs/BG8gRr3OdQSUwy1UPWrbUU8C/zwAS23X+fEgL
	XzuLJKC+Mwrotw7D2/KO2PSEwYgobuKlE/OqvoO0nUyeRIalYuf4ZNG63awq9vkuNVuOQ1MOkJz
	rg8TdYU95FapveG+b6Jq8C8PvAlkYLiUNvRzbxzL30U3TA7yoV/0ntAkM55OeytgEB7zBCeXQpQ
	6GC6hyB10NmbScC2CQ/mgSRojIMj9ca6z/5u3hf1X3/YEViw==
X-Received: by 2002:a05:690c:61c1:b0:8b2:e0c3:1f4d with SMTP id 00721157ae682-8b75eb080c3mr15285547b3.37.1796986892271;
        Fri, 11 Dec 2026 03:01:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b75eb7989bsm208547b3.28.2026.12.11.03.01.31
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:01:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so1976596eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796986891; x=1797591691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWPYbdsGLrfXzObIj3paOMmA/dGwRU9AfAEUBrZs5eA=;
        b=ZoNoICA8JSPT3ojNQmJkqc9kH8F/4bS+0WvEfFtyJrjmXnV7NL3tY44LSgeqD4ZtLY
         MTn7JLq7NHaBT4TYpfyr8eCgKJIr56rlDxSqJiAWvWyrMAyZNbop/bfBPhtI6U6Q42Tt
         aBliG5NvzRYyY7y2oAGb3h6fil/5grTOBJ538=
X-Received: by 2002:a05:7300:ed0a:b0:381:1eb7:938e with SMTP id 5a478bee46e88-389e344f48cmr2530483eec.4.1796986890354;
        Fri, 11 Dec 2026 03:01:30 -0800 (PST)
X-Received: by 2002:a05:7300:ed0a:b0:381:1eb7:938e with SMTP id 5a478bee46e88-389e344f48cmr2530450eec.4.1796986889486;
        Fri, 11 Dec 2026 03:01:29 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e6ff316fsm4846774eec.0.2026.12.11.03.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:01:28 -0800 (PST)
From: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
To: mkubecek@suse.cz,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	vsrama-krishna.nemani@broadcom.com,
	vikas.gupta@broadcom.com,
	bhargava.marreddy@broadcom.com,
	ajit.khaparde@broadcom.com,
	Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>,
	Dharmender Garg <dharmender.garg@broadcom.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>
Subject: [PATCH ethtool-next 2/3] bnge: Register dump support for extended PCIe statistics
Date: Fri, 11 Dec 2026 05:01:06 -0600
Message-ID: <20261211110107.188901-3-ramakrishna.koduri@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261211110107.188901-1-ramakrishna.koduri@broadcom.com>
References: <20261211110107.188901-1-ramakrishna.koduri@broadcom.com>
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

Newer ThorUltra firmware reports more PCIe statistics than the basic set
decoded so far. The bnge driver advertises how much of this data is
valid through ethtool_regs.version, and each version appends a block
right after the previous one, so decode the additional blocks according
to the reported version:

  Version  PCIe statistics block      Size      Total size
  1        base layout (existing)     96 bytes  96 bytes
  2        + extended layout          416 bytes 512 bytes
  3        + complete layout          56 bytes  568 bytes

 - version >= 2 (416 bytes):
   - TL credit histograms for NPH, PH and PD
   - Completion latest times, and the longest and shortest read times
   - Latest, longest and shortest read headers (4 entries each)
   - Write latency histogram with its min/max, event counter,
     accumulator and all-normal count
   - Posted, non-posted, other, blocked and completion packet counts
 - version >= 3 (56 bytes):
   - Read latency histogram with its min/max, event counter,
     accumulator and all-normal count

The PCIe statistics follow the PXP registers, starting at offset
0x3110. A driver or firmware that only reports an older version no
longer gets blocks of zeroes printed for data it does not provide. As
before, every block is checked against the length of the register buffer
before it is read.

Table entries that have no size are printed as headings, so the related
counters are grouped in the output under "TL Credit NPH Histogram",
"Wr latency histogram" and so on.

Reviewed-by: Bhargava Marreddy <bhargava.marreddy@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
Reviewed-by: Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>
Signed-off-by: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
---
 bnge.c | 233 +++++++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 227 insertions(+), 6 deletions(-)

diff --git a/bnge.c b/bnge.c
index df680f1..7ee86d9 100644
--- a/bnge.c
+++ b/bnge.c
@@ -10,15 +10,30 @@
  *
  *   0x0000 - BNGE_PXP_REG_LEN  PXP registers
  *   BNGE_PXP_REG_LEN -         PCIe statistics, present only when
- *                              regs->version is non-zero
+ *                              regs->version is non-zero.  Each
+ *                              version adds a block after the
+ *                              previous one:
+ *                                version >= 1: V1 stats
+ *                                version >= 2: V2 stats
+ *                                version >= 3: V3 stats
  */
 #define BNGE_PXP_REG_LEN	0x3110
 #define BNGE_PCIE_STATS_OFFSET	BNGE_PXP_REG_LEN
 #define BNGE_PCIE_STATS_V1_LEN	(12 * sizeof(u64))
+#define BNGE_PCIE_STATS_V2_LEN	(52 * sizeof(u64))
+#define BNGE_PCIE_STATS_V3_LEN	(7 * sizeof(u64))
+
+#define BNGE_PCIE_STATS_V1_END \
+	(BNGE_PCIE_STATS_OFFSET + BNGE_PCIE_STATS_V1_LEN)
+#define BNGE_PCIE_STATS_V2_END \
+	(BNGE_PCIE_STATS_V1_END + BNGE_PCIE_STATS_V2_LEN)
+#define BNGE_PCIE_STATS_V3_END \
+	(BNGE_PCIE_STATS_V2_END + BNGE_PCIE_STATS_V3_LEN)
 
 /* Description of one PCIe statistic.  @offset is counted in 16-bit words from
  * the start of the PCIe statistics and @size is the width of the field in
- * 16-bit words (1: u16, 2: u32, 4: u64).
+ * 16-bit words (1: u16, 2: u32, 4: u64).  An entry without a @size is a
+ * heading for the entries that follow it.
  *
  * Some u64 counters hold several smaller values packed together.  The driver
  * stores such a counter as one host-endian u64, so an entry with @bits set
@@ -72,6 +87,195 @@ static const struct bnge_pcie_stat bnge_pcie_stats_v1[] = {
 	  .shift = 32, .bits = 32, .format = "0x%llx" },
 };
 
+static const struct bnge_pcie_stat bnge_pcie_stats_v2[] = {
+	{ .name = "TL Credit NPH Histogram" },
+	{ .name = "NPH Credit = 0", .offset = 48, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "NPH Credit = 1", .offset = 50, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "NPH Credit = 2 to 3", .offset = 52, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "NPH Credit = 4 to 7", .offset = 54, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "NPH Credit = 8 to 15", .offset = 56, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "NPH Credit = 16 to 31", .offset = 58, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "NPH Credit = 32 to 63", .offset = 60, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "NPH Credit = 64 and higher", .offset = 62, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "TL Credit PH Histogram" },
+	{ .name = "PH Credit = 0", .offset = 64, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PH Credit = 1", .offset = 66, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PH Credit = 2 to 3", .offset = 68, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PH Credit = 4 to 7", .offset = 70, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PH Credit = 8 to 15", .offset = 72, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PH Credit = 16 to 31", .offset = 74, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PH Credit = 32 to 63", .offset = 76, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PH Credit = 64 and higher", .offset = 78, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "TL Credit PD Histogram" },
+	{ .name = "PD Credit = 0", .offset = 80, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PD Credit = 1 to 3", .offset = 82, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PD Credit = 4 to 7", .offset = 84, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PD Credit = 8 to 15", .offset = 86, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PD Credit = 16 to 31", .offset = 88, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PD Credit = 32 to 63", .offset = 90, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PD Credit = 64 to 127", .offset = 92, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PD Credit = 128 and higher", .offset = 94, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Cmpl latest times 0(us)", .offset = 96, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Cmpl latest times 1(us)", .offset = 98, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Cmpl latest times 2(us)", .offset = 100, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Cmpl latest times 3(us)", .offset = 102, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read time(us)", .offset = 104, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read time(us)", .offset = 106, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 0 word 0", .offset = 112, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 0 word 1", .offset = 114, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 0 word 2", .offset = 116, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 1 word 0", .offset = 120, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 1 word 1", .offset = 122, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 1 word 2", .offset = 124, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 2 word 0", .offset = 128, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 2 word 1", .offset = 130, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 2 word 2", .offset = 132, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 3 word 0", .offset = 136, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 3 word 1", .offset = 138, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Latest Read Header 3 word 2", .offset = 140, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 0 word 0", .offset = 144, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 0 word 1", .offset = 146, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 0 word 2", .offset = 148, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 1 word 0", .offset = 152, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 1 word 1", .offset = 154, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 1 word 2", .offset = 156, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 2 word 0", .offset = 160, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 2 word 1", .offset = 162, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 2 word 2", .offset = 164, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 3 word 0", .offset = 168, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 3 word 1", .offset = 170, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Longest Read Header 3 word 2", .offset = 172, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 0 word 0", .offset = 176, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 0 word 1", .offset = 178, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 0 word 2", .offset = 180, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 1 word 0", .offset = 184, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 1 word 1", .offset = 186, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 1 word 2", .offset = 188, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 2 word 0", .offset = 192, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 2 word 1", .offset = 194, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 2 word 2", .offset = 196, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 3 word 0", .offset = 200, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 3 word 1", .offset = 202, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Shortest Read Header 3 word 2", .offset = 204, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Wr latency histogram(clock cycles)" },
+	{ .name = "0 to 31", .offset = 208, .size = 2, .format = "0x%llx" },
+	{ .name = "32 to 63", .offset = 210, .size = 2, .format = "0x%llx" },
+	{ .name = "64 to 95", .offset = 212, .size = 2, .format = "0x%llx" },
+	{ .name = "96 to 127", .offset = 214, .size = 2, .format = "0x%llx" },
+	{ .name = "128 to 159", .offset = 216, .size = 2, .format = "0x%llx" },
+	{ .name = "160 to 191", .offset = 218, .size = 2, .format = "0x%llx" },
+	{ .name = "192 to 223", .offset = 220, .size = 2, .format = "0x%llx" },
+	{ .name = "224 and higher", .offset = 222, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "MIN data value", .offset = 224, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "MAX data value", .offset = 226, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "event counter", .offset = 228, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "accumulator", .offset = 230, .size = 2, .format = "0x%llx" },
+	{ .name = "Wr latency all normal count", .offset = 232, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Posted packet count", .offset = 236, .size = 4,
+	  .format = "%llu" },
+	{ .name = "Non Posted packet count", .offset = 240, .size = 4,
+	  .format = "%llu" },
+	{ .name = "Other packet count", .offset = 244, .size = 4,
+	  .format = "%llu" },
+	{ .name = "Blocked packet count", .offset = 248, .size = 4,
+	  .format = "%llu" },
+	{ .name = "Cmpl packet count", .offset = 252, .size = 4,
+	  .format = "%llu" },
+};
+
+static const struct bnge_pcie_stat bnge_pcie_stats_v3[] = {
+	{ .name = "Read latency histogram(clock cycles)" },
+	{ .name = "0 to 31", .offset = 256, .size = 2, .format = "0x%llx" },
+	{ .name = "32 to 63", .offset = 258, .size = 2, .format = "0x%llx" },
+	{ .name = "64 to 95", .offset = 260, .size = 2, .format = "0x%llx" },
+	{ .name = "96 to 127", .offset = 262, .size = 2, .format = "0x%llx" },
+	{ .name = "128 to 159", .offset = 264, .size = 2, .format = "0x%llx" },
+	{ .name = "160 to 191", .offset = 266, .size = 2, .format = "0x%llx" },
+	{ .name = "192 to 223", .offset = 268, .size = 2, .format = "0x%llx" },
+	{ .name = "224 and higher", .offset = 270, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "MIN data value", .offset = 272, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "MAX data value", .offset = 274, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "event counter", .offset = 276, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "accumulator", .offset = 278, .size = 2, .format = "0x%llx" },
+	{ .name = "Read latency all normal count", .offset = 280, .size = 2,
+	  .format = "0x%llx" },
+};
+
 static u64 bnge_pcie_stat_val(const u8 *base, const struct bnge_pcie_stat *stat)
 {
 	const u8 *p = base + stat->offset * sizeof(u16);
@@ -111,6 +315,10 @@ static int bnge_dump_pcie_stats(const struct ethtool_regs *regs,
 	}
 
 	for (i = 0; i < count; i++) {
+		if (!stats[i].size) {
+			fprintf(stdout, "%s\n", stats[i].name);
+			continue;
+		}
 		fprintf(stdout, "%-30s : ", stats[i].name);
 		val = bnge_pcie_stat_val(base, &stats[i]);
 		fprintf(stdout, stats[i].format, val);
@@ -138,6 +346,8 @@ static void bnge_dump_pxp_regs(const struct ethtool_regs *regs)
 int bnge_dump_regs(struct ethtool_drvinfo *info __maybe_unused,
 		   struct ethtool_regs *regs)
 {
+	int rc;
+
 	if (regs->len < BNGE_PXP_REG_LEN) {
 		fprintf(stdout, "Length too short, expected at least 0x%x\n",
 			BNGE_PXP_REG_LEN);
@@ -152,8 +362,19 @@ int bnge_dump_regs(struct ethtool_drvinfo *info __maybe_unused,
 	fprintf(stdout, "PCIe statistics:\n");
 	fprintf(stdout, "----------------\n");
 
-	return bnge_dump_pcie_stats(regs, bnge_pcie_stats_v1,
-				    ARRAY_SIZE(bnge_pcie_stats_v1),
-				    BNGE_PCIE_STATS_OFFSET +
-				    BNGE_PCIE_STATS_V1_LEN);
+	rc = bnge_dump_pcie_stats(regs, bnge_pcie_stats_v1,
+				  ARRAY_SIZE(bnge_pcie_stats_v1),
+				  BNGE_PCIE_STATS_V1_END);
+	if (rc || regs->version < 2)
+		return rc;
+
+	rc = bnge_dump_pcie_stats(regs, bnge_pcie_stats_v2,
+				  ARRAY_SIZE(bnge_pcie_stats_v2),
+				  BNGE_PCIE_STATS_V2_END);
+	if (rc || regs->version < 3)
+		return rc;
+
+	return bnge_dump_pcie_stats(regs, bnge_pcie_stats_v3,
+				    ARRAY_SIZE(bnge_pcie_stats_v3),
+				    BNGE_PCIE_STATS_V3_END);
 }
-- 
2.52.0

