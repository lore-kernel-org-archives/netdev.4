Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226892;
	b=EKMsRDEP/AcuQkI9vKWi0MM1y3zpKt4PBXMFjFkl8HztgUXNDsI3ztgiMDMdc1zRiSM4
	 lpj6ZOypKwbmPiYnS+BZzkBDm49XvBQxkyfmotSSsfBWjouNoJmRzjesVMZBYECNIDvq1
	 YiVtimthKnMFbt6fMuQ+M+PsWFum050MnmnuYlwb6i8iC3QdbsLKiQlZrxmS5V9a2OagT
	 ltNjj2RxppNNfiLpF/NhlXzWXMUbprO72R1CX3LH6g6M2bgDuCr6A768+r0DQ/SDAePnq
	 0OWiyEKBvZIuOHcwZnwY2xcuQfGAGsg+mJhXHtn4ZMP4AXnRi8qBCKuTsoFl5OS1rpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=3ElF6qcecXfBbziQe+qAPsjAJdI7aDOVyQQ/1QxJUWI=;
	b=R/0k8D5kNlQpwCW5sC/u5d8dJsCpx2Cajv+U6UA/Pjg/pO9vIGrh9OXivEuEHE9tWhZc
	 JhSM+Dvdr7EsAvU8lPfbE+ieHPwyR5XiAuslWx1jTSwEEWMcINoh7YlSyeeto1KdsOd2m
	 THyjhzh3NA6qIwzmA8164FZz5OMb048Qnu+JhJt9MErzyNf+BGyQS8l/G5HWF6xxS7tp4
	 3gAOB1TkH2eno2UyE+ZmZR9Hs4/KbtlwcLPQ2cUEj8rt9kV1dlErGE2o1RWA706NZFVf/
	 ZMFXTM5c5GdofiGGDTq39RDOgYS70cdnRV1vBhrUccEKzKm2agZWU1VdkegzjKn4T3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUJFiFAj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CD8606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUJFiFAj
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so3992834c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:41:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226891; cv=none;
        d=google.com; s=arc-20260327;
        b=g9Hh+AeDDMHLs6KKa+5GCFzAFx1GqCNND04K7skqonHpyu/ZmT8BfRCbiaV2vePW9D
         bepFoxh03Xdb4DpXvMT0RJSuMRcKCDf3rCytp1MfAGR0DeDTTutpKGOMNzkL3nhnoshi
         ZZp3jtJJGMRO+sYI2Qa7IGRmQQ72Fx8teCdYiBYDnnRvJCoLncyMmG2aiNQgmVua+R1Q
         CoMD8qZ+dicJtlDSAURzSVXcs1/ld+M1bnz5SbMHKb12igALGq6hJQRsZbx2W0BRCqd5
         xsghYJ7tCf5Bfhy+hRdpTREyy2ekHG9iiYWUN6yutHiGEBlVio52NsOuqn3/1cfckBKZ
         4D7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=3ElF6qcecXfBbziQe+qAPsjAJdI7aDOVyQQ/1QxJUWI=;
        fh=NQ/Z3KifU6vG59ZrtNjPMVzIZVvFuRlSXsDHF0rlPZ8=;
        b=hCTpcS2oFCqQ8f7NWpXAhQP2ztks423oCGnkdepc9/0wmu4gcqNllw3DTa9rg7flcR
         zxaD5ek8aT2QRzXkT7COipia4cqdCGVkVx3mIXxv7WSDMQVKfsdqR19/ciUkvZv7SCG/
         LTpRnIOqJaY9Cf9fhxVJfneEtX596OXuG3xNZbZXJjXHxUYOnZsP2Q0JtBjU8VO1gKuO
         0/2E2fJyeetRut2+kUfmwym/8/FdY3USG6sMChCA/fVG4Pllwssu+ZaSdlUBBklarMPX
         HVjCtrzYg6iv1g6hYaqHBF1I10j+G1g4Yc/w2BgFNU53hrsjskTs+yx/McpnUXmyFlHU
         PaFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226891; x=1797831691; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ElF6qcecXfBbziQe+qAPsjAJdI7aDOVyQQ/1QxJUWI=;
        b=fUJFiFAjcwmWYkj4lkPoAzEOfmZbYprtJ+G8PSXzKIzUqRSJTLlkTg6f7vNw2DALSv
         LOzSYzf0s8UCvEAgFs5s3VVoIojQNTuYxfgSgwCWSPOfRL57Rs58PEaf5u3RwI+K3A1g
         z2jAHhUmBulIgTfYw3ltJAemntCSYutgiKieqHJScTcBNABad+ksD1XqSJKDAiYvU5M0
         3GZNNHAXdWno7vxrcumrHIbR+Zwrp//vYjvj04dhqRsT7YUVUJ32c0hkznidKbkkcmMp
         88wxySmNkTHldzhnEr+PVXaXGSz3/Dd8OnrHlSQ3IJo1XJpJ467yCmkqfqaeEDjwwj13
         2gPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226891; x=1797831691;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3ElF6qcecXfBbziQe+qAPsjAJdI7aDOVyQQ/1QxJUWI=;
        b=FPLReATyJjhcFDaGBQjMcwVg3fCvCn6GrPBzncnYpNkD6XxNDfXwKKWrhNUl8E2ETQ
         cxs0WNMBMcXv/BRLxADGFfcE4c3voEQQjaPtFQwvrGutWmvL1gzAMoa72tDOIJM54wrs
         xbTMNKygqyoFfEsfJgpZeLQYsGePT1qnDI5gkiQDDOXabXzaFIIeOq1mwTDyAPxYvLnl
         ce4SJWZuI0FprTjMBmyaiB68gbXY1I69hVNn5ais7t1mh5sSemDRO+iOoskcQMFt9teG
         dek0gs8DIsZBt2I2CTGASesihUTgaPWV3Wv+JqyKq+MRynuhickCfdwpm1lg72aaJSDf
         tAtw==
X-Gm-Message-State: APuU4Z/RQL5/heCXWydnxHtC751HdfXrcUL+2lUE74SBvbANUPqRvoAW
	dfytrVObCTJRKHHJGCrys7XfY4v+rADwdv1D4T+VQkay1OPbyhdkGvpCcxQMPsuqEsconMLBqq5
	Mpl0ali29PIOF89IsDYqtW4vkUDV3bYSG9kz2Q2o=
X-Gm-Gg: AZFdTZctulwJOGX6pMTaKTXyYRwtx43rrgailT7bBfO4iTM4+jOxEEJ7umDJeMWvEIj
	SNFhVvp1DhVkrpIVTjsmGgdt2u9ZvD/+XePaI1jha43A+7WfYj3+iH1Jifv7zbzKtJewYmG5YSn
	j3+NmcRLqWOGS+WD81m7GSqY9HOeEKMfBv1G1Sdlbs3INbNZ/aeB+XNjTyqJzWJsmO0PqtYRIcu
	pBvhI/mZfopTyTJBx9gWajR0YiQyY633JVvF5DSfHhFc25jZMJSUYBSqNf33tazqaRDj/2kfM+B
	Vl2gsS56RUqGjgTrN3zIqVRdMuZbmdhNh0IRUNxhjKc5Hgtiyu5MC7FJBKkvSOxHFMY0GvSVxmQ
	4ok4kEB9Zy1BRJkrsiKaOeOsaeC9meIAAMajMGClbHwMqUf9y7d8cpU3qKU1Z7pRDkJw7pK4n20
	2gKN15BoQ=
X-Received: by 2002:a05:701a:cc8c:10b0:1b7:7a07:a1e5 with SMTP id
 a92af1059eb24-1b77a07a5b7mr214514c88.7.1797226891385; Sun, 13 Dec 2026
 21:41:31 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 21:41:30 -0800
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:41:30 -0800
X-Gm-Features: Aa3M54q1sg3mEe4PYL80DZXK7hbcDOpW5cXvk7kfhjv2VCiCrOkO7BLbL_UGGME
Message-ID: <CA+TLk-5MrC+X3tWFv==HGMkd61uYSSTA4CXBCYBoJrXbpCUm_A@mail.gmail.com>
Subject: mv88e6xxx: ATU devlink region snapshot can write past its table
 (code-level, no hardware test)
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Florian Fainelli <f.fainelli@gmail.com>, Vladimir Oltean <olteanv@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

mv88e6xxx_region_atu_snapshot() allocates the ATU devlink region table
by the number of FID databases, but the FID walk writes one entry per
ATU entry:

    table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
                         mv88e6xxx_num_databases(chip));
    ...
    table[*count].fid = fid;
    ...
    (*count)++;

The region is declared with the same size. A FID database can contain
multiple ATU entries; num_macs is the total ATU capacity and is larger
than num_databases on most supported chips. Examples from the
mv88e6xxx table:

    88E6095/6131/6185:  256 databases, 8192 MACs
    88E6141/6341:       256 databases, 2048 MACs
    88E6085/6097/...:  4096 databases, 8192 MACs
    88E6190/6390:      4096 databases, 16384 MACs

The driver already registers num_macs as the "ATU" devlink resource,
and the same driver enumerates every entry in one FID with getnext in
mv88e6xxx_port_db_dump_fid(), so this is not a one-entry-per-FID
operation.

Trigger: a supported DSA switch; populate the FIDs in chip->fid_bitmap
with more than num_databases ATU entries (learned or static FDB
entries); issue DEVLINK_CMD_REGION_NEW for the "atu" region. The
snapshot runs synchronously in the netlink handler and writes one
12-byte entry per ATU entry. For 88E6095, 342 entries cross a 4 KiB
kmalloc object; for the 48 KiB case, 5462 entries cross a 64 KiB
object.

Required privilege: CAP_NET_ADMIN in the netns that owns the DSA
devlink instance. This is a privileged local trigger, not an
unprivileged one.

Impact: kernel heap out-of-bounds write, 12 bytes per entry. The
written fields come from ATU registers (FID, ATU op/data, MAC bytes);
FDB MAC contents can be influenced by traffic or static entries. The
observable consequence is slab corruption, a KASAN report, or a panic.
I did not attempt exploitation.

Verification level: code inspection and the driver's own ATU semantics
only. I do not have the affected hardware and QEMU does not model these
DSA switches, so I cannot provide a KASAN trace. I am reporting this
so someone with a board can test it; I would rather be told the
analysis is wrong than have it sit unused.

Fix direction: size the table and the region by
max(num_databases, num_macs), and fail the snapshot with -ENOSPC if the
walk exceeds the allocation. This keeps the previous size for chips
where num_macs < num_databases and converts a would-be overflow into a
clean error for chips without num_macs. I have not compile-tested a
patch, so I am not sending one as a [PATCH]; I can prepare and test one
if you have hardware.

I used AI assistance to identify this issue. I am not subscribed to
the list, so please Cc me on replies.

Thanks,
Hanyang Zhou
